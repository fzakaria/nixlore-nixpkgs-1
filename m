From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlPackages.NetRemctl: init at 3.18
Date: Mon, 21 Oct 2024 10:31:21 +0000
Message-ID: <350206.patch.b34590bec59d@nixpkgs.nixlore.dev>
In-Reply-To: <350206@nixpkgs.nixlore.dev>
References: <350206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350206/commits/b34590bec59d39e3bb4421dfbdca7addde290988
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/NetRemctl/default.nix        | 20 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/perl-modules/NetRemctl/default.nix

diff --git a/pkgs/development/perl-modules/NetRemctl/default.nix b/pkgs/development/perl-modules/NetRemctl/default.nix
new file mode 100644
index 000000000000..78ee5dfdffcb
--- /dev/null
+++ b/pkgs/development/perl-modules/NetRemctl/default.nix
@@ -0,0 +1,20 @@
+{
+  buildPerlModule,
+  remctl,
+  TestPod,
+}:
+
+buildPerlModule {
+  pname = "NetRemctl";
+
+  inherit (remctl) meta src version;
+
+  postPatch = ''
+    cp -R tests/tap/perl/Test perl/t/lib
+    cd perl
+  '';
+
+  buildInputs = [ remctl ];
+
+  checkInputs = [ TestPod ];
+}
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f1d40ccc835b..8235d8fca93c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19100,6 +19100,8 @@ with self; {
     };
   };
 
+  NetRemctl = callPackage ../development/perl-modules/NetRemctl { };
+
   NetServer = buildPerlPackage {
     pname = "Net-Server";
     version = "2.014";
