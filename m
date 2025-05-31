From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux: add extraPassthru
Date: Sat, 31 May 2025 04:40:41 +0000
Message-ID: <412568.patch.d19f6eaf6f46@nixpkgs.nixlore.dev>
In-Reply-To: <412568@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568/commits/d19f6eaf6f463c1c425d7bf6e1cca1b687053126
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, kernel update scripts can't be triggered, given that
`passthru` doesn't propagate to the [final
passthru](https://github.com/NixOS/nixpkgs/blob/59138c7667b7970d205d6a05a8bfa2d78caa3643/pkgs/os-specific/linux/kernel/generic.nix#L300).
This change introduces `extraPassthru` for properly propagating it.
---
 pkgs/os-specific/linux/kernel/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 6c8ae502731e..f8ad1f892962 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -69,6 +69,7 @@ let
           "pc"
         ],
       extraMeta ? { },
+      extraPassthru ? { },
 
       isZen ? false,
       isLibre ? false,
@@ -299,6 +300,7 @@ let
 
         passthru =
           previousAttrs.passthru or { }
+          // extraPassthru
           // basicArgs
           // {
             features = kernelFeatures;
