From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixosTests.sourcehut: test repository download
Date: Fri, 01 Dec 2023 00:16:21 +0000
Message-ID: <271324.patch.8f6a342064ea@nixpkgs.nixlore.dev>
In-Reply-To: <271324@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324/commits/8f6a342064eaa4ea1444058e186dcb661c0eecce
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sourcehut/sourcehut.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/sourcehut/sourcehut.nix b/nixos/tests/sourcehut/sourcehut.nix
index 567aad172c70..0bf2b7bdac7e 100644
--- a/nixos/tests/sourcehut/sourcehut.nix
+++ b/nixos/tests/sourcehut/sourcehut.nix
@@ -189,10 +189,15 @@ in
       machine.execute("echo \"Hello world!\" > test/hello.txt")
       machine.execute("cd test && git add .")
       machine.execute("cd test && git commit -m \"Initial commit\"")
+      machine.execute("cd test && git tag v0.1")
       machine.succeed("cd test && git remote add origin gitsrht@git.${domain}:~${userName}/test")
       machine.execute("( echo -n 'git.${domain} '; cat /etc/ssh/ssh_host_ed25519_key.pub ) > ~/.ssh/known_hosts")
       machine.succeed("hut git create test")
-      machine.succeed("cd test && git push --set-upstream origin master")
+      machine.succeed("cd test && git push --tags --set-upstream origin master")
+
+      ## Verify that the repo can be downloaded as a compressed tar archive
+      machine.succeed("curl https://git.${domain}/~${userName}/test/archive/v0.1.tar.gz | tar -xz")
+      machine.succeed("diff test-v0.1/hello.txt test/hello.txt")
 
       # Testing buildsrht
       machine.wait_for_unit("buildsrht.service")
