From: "Joris Bolsens" <joris@jojolabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: don't delete the apitoken after its created
Date: Tue, 13 Feb 2024 06:51:30 +0000
Message-ID: <288466.patch.6a11b7a77777@nixpkgs.nixlore.dev>
In-Reply-To: <288466@nixpkgs.nixlore.dev>
References: <288466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288466/commits/6a11b7a77777eeea5f6f7ce062cba5d458a92875
X-GitHub-Login: JorisBolsens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was breaking the nixos-kubernetes-node-join script
the token gets copied, and then immediately overridden with /dev/null when certmgr restarts.
---
 nixos/modules/services/cluster/kubernetes/pki.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index 9a01238c2391..a4b5cb8eda86 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -192,7 +192,8 @@ in
         mkdir -p "$(dirname "${certmgrAPITokenPath}")"
         if [ -f "${cfsslAPITokenPath}" ]; then
           ln -fs "${cfsslAPITokenPath}" "${certmgrAPITokenPath}"
-        else
+        elif [ ! -f "${certmgrAPITokenPath}" ]; then
+          # Don't remove the token if it already exists
           install -m 600 /dev/null "${certmgrAPITokenPath}"
         fi
       ''
