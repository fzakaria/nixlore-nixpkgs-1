From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd: re-enable debug splitting (and disable debug section compression)
Date: Sat, 09 Dec 2023 09:21:53 +0000
Message-ID: <273096.patch.48c9ee5c875e@nixpkgs.nixlore.dev>
In-Reply-To: <273096@nixpkgs.nixlore.dev>
References: <273096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273096/commits/48c9ee5c875ee1f013e7bf28c693199d2f25d87c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 87db00c618be..e9d456484fdc 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -377,6 +377,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "dev" ] ++ (lib.optional (!buildLibsOnly) "man");
 
+
+  # Current `bpftool` can't handle BPF objects with compressed secrtions
+  # at least on i686-linux:
+  #   https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1846205807
+  dontCompressDebugSections = true;
+  separateDebugInfo = true;
+
   nativeBuildInputs =
     [
       pkg-config
