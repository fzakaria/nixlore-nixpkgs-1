From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] Accounts for our usage of a custom nixpkgs fork for XnodeOS
Date: Mon, 05 Aug 2024 04:07:27 +0000
Message-ID: <332392.patch.ef3b4c77f774@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/ef3b4c77f7749e9614b720cd851968ffd9541382
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/nix-checks.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/nix-checks.yml b/.github/workflows/nix-checks.yml
index 085b50d0ea64..44b81c43f45a 100644
--- a/.github/workflows/nix-checks.yml
+++ b/.github/workflows/nix-checks.yml
@@ -19,5 +19,8 @@ jobs:
       - name: Check Nix flake inputs
         uses: DeterminateSystems/flake-checker-action@v5
         with:
+          check-owner: false # we use our own custom fork of nixpkgs stored in other org on GitHub, so this check would fail otherwise
+          check-supported: false # we use our own custom fork of nixpkgs which uses dev as the unstable integration branch, so this check would fail otherwise
           ignore-missing-flake-lock: false
           fail-mode: true
+          send-statistics: false
