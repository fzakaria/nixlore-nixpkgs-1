From: "usertam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cormorant, cormorant-garamond: init at 3.609
Date: Sat, 15 Jun 2024 13:59:50 +0000
Message-ID: <320065.patch.618a10f33bbf@nixpkgs.nixlore.dev>
In-Reply-To: <320065@nixpkgs.nixlore.dev>
References: <320065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320065/commits/618a10f33bbfbcaaff439fb7a425ec90391e8e5a
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/by-name/co/cormorant/package.nix | 30 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/co/cormorant/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5fe363089217..d254f0e98b1c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21407,6 +21407,12 @@
     githubId = 17836748;
     name = "Mason Mackaman";
   };
+  usertam = {
+    name = "Samuel Tam";
+    email = "heiyiutam@gmail.com";
+    github = "usertam";
+    githubId = 22500027;
+  };
   uskudnik = {
     email = "urban.skudnik@gmail.com";
     github = "uskudnik";
diff --git a/pkgs/by-name/co/cormorant/package.nix b/pkgs/by-name/co/cormorant/package.nix
new file mode 100644
index 000000000000..d65cf7cb1ad3
--- /dev/null
+++ b/pkgs/by-name/co/cormorant/package.nix
@@ -0,0 +1,30 @@
+{ lib, stdenvNoCC, fetchgit }:
+
+stdenvNoCC.mkDerivation (final: {
+  pname = "cormorant";
+  version = "3.609";
+
+  src = fetchgit {
+    url = "https://github.com/CatharsisFonts/Cormorant.git";
+    rev = "v${final.version}";
+    hash = "sha256-W63N1d4NWh7JMHbdQKAjYpzcnMDSz6qkiajLRWYXVzo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/opentype $out/share/fonts/truetype
+    install -Dt $out/share/fonts/truetype $src/"1. TrueType Font Files"/*.ttf
+    install -Dt $out/share/fonts/opentype $src/"2. OpenType Files"/*.otf
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A free display type family developed by Christian Thalmann";
+    homepage = "https://github.com/CatharsisFonts/Cormorant";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ usertam ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c242eadb4a9..09c9f081a5f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28398,6 +28398,8 @@ with pkgs;
 
   cooper-hewitt = callPackage ../data/fonts/cooper-hewitt { };
 
+  cormorant-garamond = cormorant;
+
   d2coding = callPackage ../data/fonts/d2coding { };
 
   dosis = callPackage ../data/fonts/dosis { };
