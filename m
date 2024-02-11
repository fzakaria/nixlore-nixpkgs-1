From: "Jonathan Pulsifer" <jonathan@pulsifer.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: fix 'install -o' command in cfssl.preStart service
Date: Sun, 11 Feb 2024 18:51:43 +0000
Message-ID: <288116.patch.0d67ba5483c3@nixpkgs.nixlore.dev>
In-Reply-To: <288116@nixpkgs.nixlore.dev>
References: <288116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288116/commits/0d67ba5483c30e46183047374ba6b79e639f0d9c
X-GitHub-Login: jonpulsifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-u` flag is not valid, so the cfssl prestart service is failing. Replacing it with `-o` per the man page to set the owner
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
 
