From: "croissong" <croissong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: init at 0.27.0
Date: Thu, 04 Jul 2024 21:40:06 +0000
Message-ID: <306589.c2209584446@nixpkgs.nixlore.dev>
In-Reply-To: <306589@nixpkgs.nixlore.dev>
References: <306589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306589#issuecomment-2209584446
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds & works, thanks for the package!
Here are a few minor suggestions:
```diff
diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
index 18fa738034ec..97c9bd3f80f1 100644
--- a/pkgs/by-name/re/resticprofile/package.nix
+++ b/pkgs/by-name/re/resticprofile/package.nix
@@ -1,10 +1,15 @@
 {
-  lib,
+  bash,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  lib,
+  makeBinaryWrapper,
+  nix-update-script,
+  restic,
+  resticprofile,
+  testers,
 }:
-
 buildGoModule rec {
   pname = "resticprofile";
   version = "0.26.0";
@@ -24,7 +29,10 @@ buildGoModule rec {
     "-X main.builtBy=nixpkgs"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
   preCheck = ''
     rm battery_test.go # tries to get battery data
@@ -53,6 +61,24 @@ buildGoModule rec {
     runHook postInstall
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/resticprofile \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          restic
+          bash
+        ]
+      }"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = resticprofile;
+      command = "resticprofile version";
+    };
+  };
+
   meta = {
     changelog = "https://github.com/creativeprojects/resticprofile/releases/tag/${src.rev}";
     description = "Configuration profiles manager for restic backup";
```
- I think [passthru.updateScript](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) is best practice to ensure the package is automatically updated by [nix-update](https://github.com/Mic92/nix-update)
- [testers.testVersion](https://ryantm.github.io/nixpkgs/builders/testers/#tester-testVersion) adds a basic test for the executable (see also https://nixos.org/manual/nixpkgs/stable/#var-meta-tests-packages)
- As discussed above, I added makeBinaryWrapper to make the `restic` & `bash` executables available on the package PATH. However, this only works partially:

  - The systemd unit generated via `resticprofile schedule` contains the original `bin/.resticprofile-wrapped` executable instead of the wrapper. I think the culprit here is that resticprofile uses [os.Executable()](https://github.com/creativeprojects/resticprofile/blob/master/schedule_jobs.go#L41) to find its own path, but [makeBinaryWrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh) only overrides `argv0`. I couldn't find a solution to change it for `os.Executable()`.
  But if you manually edit the generated systemd unit to use `bin/resticprofile`, it works!

  - You also need to add all other binaries you might use in your resticprofile scripts/hooks to the PATH. I added `bash` for some basic support, but for all other binaries a user might need, I think the best solution is to just create the systemd unit via nix instead, where you can use [systemd.user.services.<name>.path](https://nixos.org/manual/nixos/stable/options#opt-systemd.user.services._name_.path) to add further packages.

PS: feel free to add me as maintainer :)
