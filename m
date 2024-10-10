From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tmate-ssh-server: Fix typo, chown -> chmod
Date: Thu, 10 Oct 2024 07:06:12 +0000
Message-ID: <347678.patch.30a99334c36b@nixpkgs.nixlore.dev>
In-Reply-To: <347678@nixpkgs.nixlore.dev>
References: <347678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347678/commits/30a99334c36ba95d5c607789382682845ff53551
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tmate-ssh-server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/tmate-ssh-server.nix b/nixos/tests/tmate-ssh-server.nix
index 9f4d7aa379ac..593663a13a4e 100644
--- a/nixos/tests/tmate-ssh-server.nix
+++ b/nixos/tests/tmate-ssh-server.nix
@@ -6,9 +6,9 @@ let
   setUpPrivateKey = name: ''
     ${name}.succeed(
         "mkdir -p /root/.ssh",
-        "chown 700 /root/.ssh",
+        "chmod 700 /root/.ssh",
         "cat '${snakeOilPrivateKey}' > /root/.ssh/id_snakeoil",
-        "chown 600 /root/.ssh/id_snakeoil",
+        "chmod 600 /root/.ssh/id_snakeoil",
     )
     ${name}.wait_for_file("/root/.ssh/id_snakeoil")
   '';
