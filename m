From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bloodspilot-client: fix build
Date: Sun, 23 Mar 2025 11:49:52 +0000
Message-ID: <392353.patch.e37af90747da@nixpkgs.nixlore.dev>
In-Reply-To: <392353@nixpkgs.nixlore.dev>
References: <392353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392353/commits/e37af90747da8c546c876033a461ce6c2b160f9b
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xpilot/bloodspilot-client.nix      |  2 +
 .../xpilot/bloodspilot-sdl-window-fix.patch   | 95 +++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch

diff --git a/pkgs/games/xpilot/bloodspilot-client.nix b/pkgs/games/xpilot/bloodspilot-client.nix
index 96e4b0d8a73b..b87907a3a7f3 100644
--- a/pkgs/games/xpilot/bloodspilot-client.nix
+++ b/pkgs/games/xpilot/bloodspilot-client.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
     sha256 = "1qwl95av5an2zl01m7saj6fyy49xpixga7gbn4lwbpgpqs1rbwxj";
   };
 
+  patches = [ ./bloodspilot-sdl-window-fix.patch ];
+
   buildInputs = [
     libX11
     SDL
diff --git a/pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch b/pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch
new file mode 100644
index 000000000000..8ce71780a0f6
--- /dev/null
+++ b/pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch
@@ -0,0 +1,95 @@
+--- a/src/client/sdl/scrap.c	2012-09-02 11:25:23.000000000 +0200
++++ b/src/client/sdl/scrap.c	2025-03-23 12:01:51.968751308 +0100
+@@ -71,13 +71,13 @@
+ #if defined(X11_SCRAP)
+ /* * */
+ static Display *SDL_Display;
+-static Window SDL_Window;
++static Window BloodsPilot_SDL_Window;
+ static void (*Lock_Display) (void);
+ static void (*Unlock_Display) (void);
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-static HWND SDL_Window;
++static HWND BloodsPilot_SDL_Window;
+ 
+ #elif defined(QNX_SCRAP)
+ /* * */
+@@ -274,7 +274,7 @@
+ /* * */
+ 		if (info.subsystem == SDL_SYSWM_X11) {
+ 			SDL_Display = info.info.x11.display;
+-			SDL_Window = info.info.x11.window;
++			BloodsPilot_SDL_Window = info.info.x11.window;
+ 			Lock_Display = info.info.x11.lock_func;
+ 			Unlock_Display = info.info.x11.unlock_func;
+ 
+@@ -290,7 +290,7 @@
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-		SDL_Window = info.window;
++		BloodsPilot_SDL_Window = info.window;
+ 		retval = 0;
+ 
+ #elif defined(QNX_SCRAP)
+@@ -310,12 +310,12 @@
+ #if defined(X11_SCRAP)
+ /* * */
+ 	Lock_Display();
+-	retval = (XGetSelectionOwner(SDL_Display, XA_PRIMARY) != SDL_Window);
++	retval = (XGetSelectionOwner(SDL_Display, XA_PRIMARY) != BloodsPilot_SDL_Window);
+ 	Unlock_Display();
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-	retval = (GetClipboardOwner() != SDL_Window);
++	retval = (GetClipboardOwner() != BloodsPilot_SDL_Window);
+ 
+ #elif defined(QNX_SCRAP)
+ /* * */
+@@ -346,14 +346,14 @@
+ 				(unsigned char *) dst, dstlen);
+ 		free(dst);
+ 		if (lost_scrap())
+-			XSetSelectionOwner(SDL_Display, XA_PRIMARY, SDL_Window,
++			XSetSelectionOwner(SDL_Display, XA_PRIMARY, BloodsPilot_SDL_Window,
+ 					   CurrentTime);
+ 		Unlock_Display();
+ 	}
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-	if (OpenClipboard(SDL_Window)) {
++	if (OpenClipboard(BloodsPilot_SDL_Window)) {
+ 		HANDLE hMem;
+ 
+ 		hMem = GlobalAlloc((GMEM_MOVEABLE | GMEM_DDESHARE), dstlen);
+@@ -441,7 +441,7 @@
+ 		Lock_Display();
+ 		owner = XGetSelectionOwner(SDL_Display, XA_PRIMARY);
+ 		Unlock_Display();
+-		if ((owner == None) || (owner == SDL_Window)) {
++		if ((owner == None) || (owner == BloodsPilot_SDL_Window)) {
+ 			owner = DefaultRootWindow(SDL_Display);
+ 			selection1 = XA_CUT_BUFFER0;
+ 		}
+@@ -449,7 +449,7 @@
+ 			int selection_response = 0;
+ 			SDL_Event event;
+ 
+-			owner = SDL_Window;
++			owner = BloodsPilot_SDL_Window;
+ 			Lock_Display();
+ 			selection1 = XInternAtom(SDL_Display, "SDL_SELECTION", False);
+ 			XConvertSelection(SDL_Display, XA_PRIMARY, format,
+@@ -485,7 +485,7 @@
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-	if (IsClipboardFormatAvailable(format) && OpenClipboard(SDL_Window)) {
++	if (IsClipboardFormatAvailable(format) && OpenClipboard(BloodsPilot_SDL_Window)) {
+ 		HANDLE hMem;
+ 		char *src;
+ 
