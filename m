From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.distrax: mark as broken on darwin
Date: Sun, 12 Jan 2025 18:34:47 +0000
Message-ID: <373258.patch.592ecaaa4efd@nixpkgs.nixlore.dev>
In-Reply-To: <373258@nixpkgs.nixlore.dev>
References: <373258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373258/commits/592ecaaa4efde6d1e30b81db130bc5713b111180
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distrax/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index 6cae7b75ee6b..ab3ffdad7558 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -99,5 +99,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/google-deepmind/distrax/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ onny ];
+    badPlatforms = [
+      # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
