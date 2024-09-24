From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Disable shadowstack
Date: Tue, 24 Sep 2024 20:08:08 +0000
Message-ID: <344292.patch.69948ad6029a@nixpkgs.nixlore.dev>
In-Reply-To: <344292@nixpkgs.nixlore.dev>
References: <344292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344292/commits/69948ad6029a04746f761e06a50728488c6133ee
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to zerocallusedregs, it breaks clang -target bpf calls.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index eb948f2c9e17..4b1d408c19bc 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -306,7 +306,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=111523
     "trivialautovarinit"
     # breaks clang -target bpf; should be fixed to filter target?
-  ] ++ (lib.optional withLibBPF "zerocallusedregs");
+  ] ++ (lib.optionals withLibBPF ["zerocallusedregs" "shadowstack"]);
 
   nativeBuildInputs =
     [
