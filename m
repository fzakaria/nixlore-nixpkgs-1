From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] auto-cpufreq: fix build
Date: Tue, 25 Mar 2025 13:54:10 +0000
Message-ID: <393082.patch.aafdfe2d0190@nixpkgs.nixlore.dev>
In-Reply-To: <393082@nixpkgs.nixlore.dev>
References: <393082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393082/commits/aafdfe2d0190d4efb7c81f5f82ab3c11c3e5fc67
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index be9060cb18cd..58415c880403 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -93,6 +93,8 @@ python3Packages.buildPythonPackage rec {
     cp scripts/org.auto-cpufreq.pkexec.policy $out/share/polkit-1/actions
   '';
 
+  pythonRelaxDeps = [ "psutil" ];
+
   passthru.tests = {
     inherit (nixosTests) auto-cpufreq;
   };
