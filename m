From: "Joris Bolsens" <joris@jojolabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: use correct `-o` option with bash install when copying certs in cfssl prestart script
Date: Sat, 10 Feb 2024 09:24:57 +0000
Message-ID: <287708.patch.1856e7e4b1e4@nixpkgs.nixlore.dev>
In-Reply-To: <287708@nixpkgs.nixlore.dev>
References: <287708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287708/commits/1856e7e4b1e4660b0eeb209e677bb80561addf6b
X-GitHub-Login: JorisBolsens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/pki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index c47ceb218e66..9a01238c2391 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -174,7 +174,7 @@ in
       '')
       (optionalString cfg.genCfsslAPIToken ''
         if [ ! -f "${cfsslAPITokenPath}" ]; then
-          install -u cfssl -m 400 <(head -c ${toString (cfsslAPITokenLength / 2)} /dev/urandom | od -An -t x | tr -d ' ') "${cfsslAPITokenPath}"
+          install -o cfssl -m 400 <(head -c ${toString (cfsslAPITokenLength / 2)} /dev/urandom | od -An -t x | tr -d ' ') "${cfsslAPITokenPath}"
         fi
       '')]);
 
