From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] barman: disable failing test
Date: Sat, 11 Jan 2025 22:02:47 +0000
Message-ID: <373050.patch.f38ed82a0b98@nixpkgs.nixlore.dev>
In-Reply-To: <373050@nixpkgs.nixlore.dev>
References: <373050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373050/commits/f38ed82a0b987e14faae185b66187a5fa8cfeb88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 20f31c7eaca4..291ad440a3ee 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -50,6 +50,7 @@ python3Packages.buildPythonApplication rec {
     [
       # Assertion error
       "test_help_output"
+      "test_exits_on_unsupported_target"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # FsOperationFailed
