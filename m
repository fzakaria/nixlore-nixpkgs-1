From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/udisks2: actually start udisks
Date: Sun, 12 Nov 2023 09:10:22 +0000
Message-ID: <267008.patch.2e5993d508e9@nixpkgs.nixlore.dev>
In-Reply-To: <267008@nixpkgs.nixlore.dev>
References: <267008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267008/commits/2e5993d508e9e1aaf89e118854ccb5d1e829b8d7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/udisks2.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
index 6afb200f8566..8cc148750c7b 100644
--- a/nixos/tests/udisks2.nix
+++ b/nixos/tests/udisks2.nix
@@ -32,6 +32,9 @@ in
     ''
       import lzma
 
+      machine.systemctl("start udisks2")
+      machine.wait_for_unit("udisks2.service")
+
       with lzma.open(
           "${stick}"
       ) as data, open(machine.state_dir / "usbstick.img", "wb") as stick:
