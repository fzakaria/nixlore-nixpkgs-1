From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mq-cli: remove
Date: Sat, 25 Jan 2025 11:00:15 +0000
Message-ID: <376658.patch.561270c9474f@nixpkgs.nixlore.dev>
In-Reply-To: <376658@nixpkgs.nixlore.dev>
References: <376658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376658/commits/561270c9474ff03128d63802aeb6f8b6b74c8189
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 pkgs/by-name/mq/mq-cli/package.nix | 28 ----------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/mq/mq-cli/package.nix

diff --git a/pkgs/by-name/mq/mq-cli/package.nix b/pkgs/by-name/mq/mq-cli/package.nix
deleted file mode 100644
index 1e3867616505..000000000000
--- a/pkgs/by-name/mq/mq-cli/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mq-cli";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "aprilabank";
-    repo = "mq-cli";
-    rev = "v${version}";
-    sha256 = "02z85waj5jc312biv2qhbgplsggxgjmfmyv9v8b1ky0iq1mpxjw7";
-  };
-
-  cargoHash = "sha256-kZox1QhMPFC5l8mJNxh6C3tiNYMgfmLyWLhkdigEs6Y=";
-
-  meta = with lib; {
-    description = "CLI tool to manage POSIX message queues";
-    homepage = "https://github.com/aprilabank/mq-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ tazjin ];
-    platforms = platforms.linux;
-    mainProgram = "mq";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..b8c055e88889 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -888,6 +888,7 @@ mapAliases {
   mpd_clientlib = throw "'mpd_clientlib' has been renamed to/replaced by 'libmpdclient'"; # Converted to throw 2024-10-17
   mpdevil = plattenalbum; # Added 2024-05-22
   mpg321 = throw "'mpg321' has been removed due to it being unmaintained by upstream. Consider using mpg123 instead."; # Added 2024-05-10
+  mq-cli = throw "'mq-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   mrkd = throw "'mrkd' has been removed as it is unmaintained since 2021"; # Added 2024-12-21
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
   mupdf_1_17 = throw "'mupdf_1_17' has been removed due to being outdated and insecure. Consider using 'mupdf' instead."; # Added 2024-08-22
