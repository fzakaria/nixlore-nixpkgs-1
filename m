From: "Kevin Brubeck Unhammer" <unhammer@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Note on how to use shadowSetup with buildLayeredImage
Date: Mon, 13 Nov 2023 14:11:19 +0000
Message-ID: <267220.patch.cfee2ae4531c@nixpkgs.nixlore.dev>
In-Reply-To: <267220@nixpkgs.nixlore.dev>
References: <267220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267220/commits/cfee2ae4531cf820bde8a8e2471817c98b6aadc0
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/images/dockertools.section.md | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 42d6e297f529..38920bd8da4e 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -370,6 +370,19 @@ buildImage {
 
 Creating base files like `/etc/passwd` or `/etc/login.defs` is necessary for shadow-utils to manipulate users and groups.
 
+When using `buildLayeredImage`, you can put this in `fakeRootCommands` if you `enableFakechroot`:
+```nix
+buildLayeredImage {
+  name = "shadow-layered";
+
+  fakeRootCommands = ''
+    #!${pkgs.runtimeShell}
+    ${pkgs.dockerTools.shadowSetup}
+  '';
+  enableFakechroot = true;
+}
+```
+
 ## fakeNss {#ssec-pkgs-dockerTools-fakeNss}
 
 If your primary goal is providing a basic skeleton for user lookups to work,
