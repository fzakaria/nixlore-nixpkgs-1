From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Fri, 15 Mar 2024 14:34:07 +0000
Message-ID: <295650.c1999799118@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-1999799118
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a trivial fix, without Rosetta support (https://github.com/apple-oss-distributions/system_cmds/commit/8579bd456573d7d205fec79af332a12e12464a60), though. 

```diff
diff --git a/arch.tproj/arch.c b/arch.tproj/arch.c
index 4152bf0..c2c24b5 100644
--- a/arch.tproj/arch.c
+++ b/arch.tproj/arch.c
@@ -75,9 +75,10 @@ static const CPUTypes knownArchs[] = {
 #if defined(__i386__) || defined(__x86_64__)
     {"i386", CPU_TYPE_I386},
     {"x86_64", CPU_TYPE_X86_64},
+#elif defined(__arm64__)
+    {"arm64", CPU_TYPE_ARM64},
 #elif defined(__arm__)
     {"arm", CPU_TYPE_ARM},
-#endif
 #else
 #error "Unsupported architecture"
 #endif
@@ -99,10 +100,12 @@ extern char **environ;
 #if defined(__i386__) || defined(__x86_64__)
 #define NATIVE_32	"i386"
 #define NATIVE_64	"x86_64"
+#elif defined(__arm64__)
+#define NATIVE_64	"arm64"
+#define NATIVE_32	NULL
 #elif defined(__arm__)
 #define NATIVE_32	"arm"
 #define NATIVE_64	NULL
-#endif
 #else
 #error "Unsupported architecture"
 #endif

```
