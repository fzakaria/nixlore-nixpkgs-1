From: "Markus Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.ngingx-http3: fix race condition
Date: Sun, 08 Jun 2025 01:24:33 +0000
Message-ID: <414891.patch.b4f21322d782@nixpkgs.nixlore.dev>
In-Reply-To: <414891@nixpkgs.nixlore.dev>
References: <414891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414891/commits/b4f21322d7822989d91df85b6495d7a07ea00abe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make the client wait for its network to come up before starting test

without the wait, the client might try to access the network before its
own network stack is up, as evidenced in
https://hydra.nixos.org/build/299048133/nixlog/9/tail

(cherry picked from commit 962db8079611bf6c3282197436b37af3ddbb4718)
---
 nixos/tests/nginx-http3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
index 1d6cd56294be..1c0326d0f0f6 100644
--- a/nixos/tests/nginx-http3.nix
+++ b/nixos/tests/nginx-http3.nix
@@ -90,6 +90,7 @@ builtins.listToAttrs (
 
           server.wait_for_unit("nginx")
           server.wait_for_open_port(443)
+          client.wait_for_unit("network-online.target")
 
           # Check http connections
           client.succeed("curl --verbose --http3-only https://acme.test | grep 'Hello World!'")
