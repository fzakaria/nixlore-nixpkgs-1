From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: add header-only option and alias for toml++
Date: Tue, 30 Sep 2025 19:50:02 +0000
Message-ID: <396842.c3353573812@nixpkgs.nixlore.dev>
In-Reply-To: <396842@nixpkgs.nixlore.dev>
References: <396842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396842#issuecomment-3353573812
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I thought about this for a bit. I think we should just split up the package into multiple outputs, instead of having a build-time option. Building the library doesn't cost a lot, and we can save some space on end-users' machines by splitting up the library from the test binaries and dev files.

All we would have to do is this:
```patch
diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 1dbdf62c90c6..07ecd0e6fda6 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -53,6 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   # libc++abi: terminating due to uncaught exception of type std::runtime_error: collate_byname<char>::collate_byname failed to construct for
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
     tests.pkg-config = testers.hasPkgConfigModules {

```
By making this change, `.out` will contain the library, `.dev` the headers and `.bin` the test programs. So if you were to replace your first commit with this change, I think this would be good to get merged.
