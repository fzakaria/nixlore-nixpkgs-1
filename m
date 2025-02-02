From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openssh: add post-quantum KexAlgorithms introduced in v9.9
Date: Sun, 02 Feb 2025 16:51:49 +0000
Message-ID: <378875.patch.1b14de6df34f@nixpkgs.nixlore.dev>
In-Reply-To: <378875@nixpkgs.nixlore.dev>
References: <378875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378875/commits/1b14de6df34f9db80962905c13796feddca1e18a
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mlkem768x25519-sha256` and the vendor-neutral `sntrup761x25519-sha512`
name are new in OpenSSH 9.9 <https://www.openssh.com/txt/release-9.9>

Co-authored-by: Mynacol <Mynacol@users.noreply.github.com>
---
 nixos/modules/services/networking/ssh/sshd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 26ca39f73d39..e05eb7047a4f 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -415,6 +415,8 @@ in
             KexAlgorithms = lib.mkOption {
               type = lib.types.nullOr (lib.types.listOf lib.types.str);
               default = [
+                "mlkem768x25519-sha256"
+                "sntrup761x25519-sha512"
                 "sntrup761x25519-sha512@openssh.com"
                 "curve25519-sha256"
                 "curve25519-sha256@libssh.org"
