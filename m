From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gitlab: fix
Date: Tue, 15 Apr 2025 11:06:55 +0000
Message-ID: <398837.patch.a8a3dca6f281@nixpkgs.nixlore.dev>
In-Reply-To: <398837@nixpkgs.nixlore.dev>
References: <398837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398837/commits/a8a3dca6f2814d602772a1b8365a3b891b6001ba
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the .ssh folder already exists by now, but this fixes it
for now and makes sure it won't regress if the folder does not exist
anymore.
---
 nixos/tests/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index da27cfbbc195..3cf201bba74f 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -249,7 +249,7 @@ in
           with subtest("Setup Git and SSH for Alice"):
               gitlab.succeed("git config --global user.name Alice")
               gitlab.succeed("git config --global user.email alice@nixos.invalid")
-              gitlab.succeed("mkdir -m 700 /root/.ssh")
+              gitlab.succeed("mkdir -p -m 700 /root/.ssh")
               gitlab.succeed("cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa")
               gitlab.succeed("chmod 600 /root/.ssh/id_ecdsa")
               gitlab.succeed(
