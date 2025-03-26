From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: use zero for trivialautovarinit
Date: Wed, 26 Mar 2025 09:30:20 +0000
Message-ID: <393344.patch.c121849c943c@nixpkgs.nixlore.dev>
In-Reply-To: <393344@nixpkgs.nixlore.dev>
References: <393344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393344/commits/c121849c943c7e72e2cf37b55b93ce5667a94b0e
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 4440d99ccaba..83478923fa08 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -120,7 +120,7 @@ for flag in "${!hardeningEnableMap[@]}"; do
       ;;
     trivialautovarinit)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling trivialautovarinit >&2; fi
-      hardeningCFlagsBefore+=('-ftrivial-auto-var-init=pattern')
+      hardeningCFlagsBefore+=('-ftrivial-auto-var-init=zero')
       ;;
     format)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling format >&2; fi
