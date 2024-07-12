From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] k3s/tests/auto-deploy: fix race condition
Date: Fri, 12 Jul 2024 14:55:53 +0000
Message-ID: <326575.patch.e3e012325b3e@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575/commits/e3e012325b3e36b4e6d1df99875cdd16976c208e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: wrmilling marcusramberg
---
 nixos/tests/k3s/auto-deploy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/k3s/auto-deploy.nix b/nixos/tests/k3s/auto-deploy.nix
index d60aede950e7..11eed4aef95f 100644
--- a/nixos/tests/k3s/auto-deploy.nix
+++ b/nixos/tests/k3s/auto-deploy.nix
@@ -109,8 +109,8 @@ import ../make-test-python.nix (
       machine.succeed("ls /var/lib/rancher/k3s/server/manifests/hello.yaml")
 
       # check if container images got imported
-      machine.succeed("crictl img | grep 'test\.local/pause'")
-      machine.succeed("crictl img | grep 'test\.local/hello'")
+      machine.wait_until_succeeds("crictl img | grep 'test\.local/pause'")
+      machine.wait_until_succeeds("crictl img | grep 'test\.local/hello'")
 
       # check if resources of manifests got created
       machine.wait_until_succeeds("kubectl get ns foo")
