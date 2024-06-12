From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wine64Packages.{unstable,staging}: update GPTK patch for Wine 9.12
Date: Wed, 12 Jun 2024 04:04:01 +0000
Message-ID: <319212.patch.62804dcb49ce@nixpkgs.nixlore.dev>
In-Reply-To: <319212@nixpkgs.nixlore.dev>
References: <319212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319212/commits/62804dcb49ce4a8b4283619076705f5c76dc0594
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix     |  1 +
 ...c.drv-changes-for-GPTK-compatibility.patch | 55 ++++++++++++++-----
 2 files changed, 41 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index cebe5feeaf1f..913e3af6931d 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -117,6 +117,7 @@ lib.optionalAttrs (buildScript != null) { builder = buildScript; }
     (substituteAll {
       src = ./gptk/0001-winemac.drv-changes-for-GPTK-compatibility.patch;
       usePre910API = if lib.versionOlder finalAttrs.version "9.10" then 1 else 0;
+      usePre912API = if lib.versionOlder finalAttrs.version "9.12" then 1 else 0;
     })
     (substituteAll {
       src =
diff --git a/pkgs/applications/emulators/wine/gptk/0001-winemac.drv-changes-for-GPTK-compatibility.patch b/pkgs/applications/emulators/wine/gptk/0001-winemac.drv-changes-for-GPTK-compatibility.patch
index cea99baa9693..7df367f9c9f7 100644
--- a/pkgs/applications/emulators/wine/gptk/0001-winemac.drv-changes-for-GPTK-compatibility.patch
+++ b/pkgs/applications/emulators/wine/gptk/0001-winemac.drv-changes-for-GPTK-compatibility.patch
@@ -1,14 +1,14 @@
-From b784fad5792ac7b47b9a3353435083e7d8c19039 Mon Sep 17 00:00:00 2001
+From 4c3d6688545cc768c56a30c22b76120a753708fc Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Fri, 7 Jun 2024 21:43:16 -0400
 Subject: [PATCH 1/3] winemac.drv changes for GPTK compatibility
 
 ---
  dlls/winemac.drv/Makefile.in |   3 +-
- dlls/winemac.drv/dllmain.c   |  75 ++++++++
- dlls/winemac.drv/gpt.c       | 340 +++++++++++++++++++++++++++++++++++
- dlls/winemac.drv/unixlib.h   |  45 +++++
- 4 files changed, 462 insertions(+), 1 deletion(-)
+ dlls/winemac.drv/dllmain.c   |  81 ++++++++
+ dlls/winemac.drv/gpt.c       | 358 +++++++++++++++++++++++++++++++++++
+ dlls/winemac.drv/unixlib.h   |  46 +++++
+ 4 files changed, 487 insertions(+), 1 deletion(-)
  create mode 100644 dlls/winemac.drv/gpt.c
 
 diff --git a/dlls/winemac.drv/Makefile.in b/dlls/winemac.drv/Makefile.in
@@ -33,15 +33,20 @@ index e3e71c5f4cc..0690cc71008 100644
  	keyboard.c \
  	macdrv_main.c \
 diff --git a/dlls/winemac.drv/dllmain.c b/dlls/winemac.drv/dllmain.c
-index bd381bc9fc2..8f3af0c272a 100644
+index bd381bc9fc2..940b549e082 100644
 --- a/dlls/winemac.drv/dllmain.c
 +++ b/dlls/winemac.drv/dllmain.c
-@@ -40,6 +40,76 @@ struct quit_info {
+@@ -40,6 +40,81 @@ struct quit_info {
      BOOL                replied;
  };
  
 +#if defined(__x86_64__)
 +
++static DPI_AWARENESS_CONTEXT WINAPI macdrv_getthreaddpiawarenesscontext(void)
++{
++    return GetThreadDpiAwarenessContext();
++}
++
 +static NTSTATUS WINAPI macdrv_regcreateopenkeyexa(void *arg, ULONG size)
 +{
 +    struct regcreateopenkeyexa_params *params = arg;
@@ -113,11 +118,12 @@ index bd381bc9fc2..8f3af0c272a 100644
  
  static BOOL CALLBACK get_process_windows(HWND hwnd, LPARAM lp)
  {
-@@ -375,6 +445,11 @@ static const KERNEL_CALLBACK_PROC kernel_callbacks[] =
+@@ -375,6 +450,12 @@ static const KERNEL_CALLBACK_PROC kernel_callbacks[] =
      macdrv_dnd_query_drag,
      macdrv_dnd_query_drop,
      macdrv_dnd_query_exited,
 +#if defined(__x86_64__)
++    macdrv_getthreaddpiawarenesscontext,
 +    macdrv_regcreateopenkeyexa,
 +    macdrv_regqueryvalueexa,
 +    macdrv_regsetvalueexa,
@@ -127,10 +133,10 @@ index bd381bc9fc2..8f3af0c272a 100644
  C_ASSERT(NtUserDriverCallbackFirst + ARRAYSIZE(kernel_callbacks) == client_func_last);
 diff --git a/dlls/winemac.drv/gpt.c b/dlls/winemac.drv/gpt.c
 new file mode 100644
-index 00000000000..7017a274cde
+index 00000000000..55045831c5a
 --- /dev/null
 +++ b/dlls/winemac.drv/gpt.c
-@@ -0,0 +1,340 @@
+@@ -0,0 +1,358 @@
 +/*
 + * Mac graphics driver hooks for Apple Game Porting Toolkit D3D layer
 + *
@@ -206,10 +212,14 @@ index 00000000000..7017a274cde
 +    TRACE("macdrv_init_display_devices %d\n", p1);
 +#if @usePre910API@
 +    macdrv_init_display_devices(p1);
-+#else
++#elif @usePre912API@
 +    if (p1) {
 +        NtUserCallNoParam(NtUserCallNoParam_UpdateDisplayCache);
 +    }
++#else
++    if (p1) {
++        NtUserCallNoParam(NtUserCallNoParam_DisplayModeChanged);
++    }
 +#endif
 +}
 +
@@ -402,7 +412,14 @@ index 00000000000..7017a274cde
 +static BOOL WINAPI my_AdjustWindowRectEx(LPRECT p1,DWORD p2,BOOL p3,DWORD p4)
 +{
 +    TRACE("AdjustWindowRectEx %p %u %d %u\n", p1, p2, p3, p4);
++#if @usePre912API@
 +    return AdjustWindowRectEx(p1, p2, p3, p4);
++#else
++    UINT dpi = NTUSER_DPI_CONTEXT_GET_DPI(
++        (UINT_PTR) macdrv_client_func(client_func_getthreaddpiawarenesscontext, NULL, 0)
++    );
++    return NtUserAdjustWindowRect( p1, p2, p3, p4, dpi );
++#endif
 +}
 +
 +static LONG_PTR WINAPI my_GetWindowLongPtrW(HWND h,int nIndex)
@@ -415,7 +432,14 @@ index 00000000000..7017a274cde
 +static BOOL WINAPI my_GetWindowRect(HWND h, LPRECT rect)
 +{
 +    TRACE("GetWindowRect %p %p\n", h, rect);
++#if @usePre912API@
 +    return NtUserGetWindowRect(h, rect);
++#else
++    UINT dpi = NTUSER_DPI_CONTEXT_GET_DPI(
++        (UINT_PTR) macdrv_client_func(client_func_getthreaddpiawarenesscontext, NULL, 0)
++    );
++    return NtUserGetWindowRect(h, rect, dpi);
++#endif
 +}
 +
 +static BOOL WINAPI my_MoveWindow(HWND h, int X,int Y,int nWidth,int nHeight,BOOL bRepaint)
@@ -472,14 +496,15 @@ index 00000000000..7017a274cde
 +
 +#endif
 diff --git a/dlls/winemac.drv/unixlib.h b/dlls/winemac.drv/unixlib.h
-index e77a31a86c1..365faf66a34 100644
+index e77a31a86c1..0d86152afbe 100644
 --- a/dlls/winemac.drv/unixlib.h
 +++ b/dlls/winemac.drv/unixlib.h
-@@ -83,6 +83,11 @@
+@@ -83,6 +83,12 @@
      client_func_dnd_query_drag,
      client_func_dnd_query_drop,
      client_func_dnd_query_exited,
 +#if defined(__x86_64__)
++    client_func_getthreaddpiawarenesscontext,
 +    client_func_regcreateopenkeyexa,
 +    client_func_regqueryvalueexa,
 +    client_func_regsetvalueexa,
@@ -487,7 +512,7 @@ index e77a31a86c1..365faf66a34 100644
      client_func_last
  };
  
-@@ -128,6 +133,46 @@
+@@ -128,6 +134,46 @@
      UINT32 hwnd;
  };
  
@@ -535,5 +560,5 @@ index e77a31a86c1..365faf66a34 100644
  {
      return (void *)(UINT_PTR)param;
 -- 
-2.45.1
+2.45.2
 
