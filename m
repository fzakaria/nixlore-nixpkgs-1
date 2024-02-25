From: "Bradley Nelson" <bradely@nel.family>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mdns-reflector: init at unstable-2023-09-15
Date: Sun, 25 Feb 2024 07:08:13 +0000
Message-ID: <291303.patch.48de65183086@nixpkgs.nixlore.dev>
In-Reply-To: <291303@nixpkgs.nixlore.dev>
References: <291303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291303/commits/48de6518308639c0494225692c0a28c2a7652bcf
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  7 ++++++
 pkgs/by-name/md/mdns-reflector/package.nix | 25 ++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/md/mdns-reflector/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 116fc5dbab22..b7d0008718cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2281,6 +2281,13 @@
     githubId = 164148;
     name = "Ben Darwin";
   };
+  bcnelson = {
+    email = "bradely@nel.family";
+    github = "bcnelson";
+    githubId = 5659892;
+    matrix = "@bcnelson:matrix.org";
+    name = "Bradley Nelson";
+  };
   bdd = {
     email = "bdd@mindcast.org";
     github = "bdd";
diff --git a/pkgs/by-name/md/mdns-reflector/package.nix b/pkgs/by-name/md/mdns-reflector/package.nix
new file mode 100644
index 000000000000..b0454ac268bd
--- /dev/null
+++ b/pkgs/by-name/md/mdns-reflector/package.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, unstableGitUpdater, cmake, lib }: stdenv.mkDerivation rec {
+  pname = "mdns-reflector";
+  version = "unstable-2023-09-15";
+  src = fetchFromGitHub {
+    owner = "vfreex";
+    repo = "mdns-reflector";
+    rev = "4b4cd3b196f09b507d9a32c7488491bbd5071ba6";
+    sha256 = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
+  };
+
+  buildInputs = [ cmake ];
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/vfreex/mdns-reflector.git";
+  };
+
+  meta = with lib; {
+    description = "A lightweight and performant multicast DNS (mDNS) reflector";
+    homepage = "https://github.com/vfreex/mdns-reflector";
+    license = licenses.gpl3Only;
+    meta.platforms = platforms.linux;
+    maintainers = with maintainers; [ bcnelson ];
+    mainProgram = "mdns-reflector";
+  };
+}
