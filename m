From: "Francesco Noacco" <francesco.noacco2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astartectl: remove no longer needed version override
Date: Wed, 11 Sep 2024 12:13:55 +0000
Message-ID: <341188.patch.c10dfce27892@nixpkgs.nixlore.dev>
In-Reply-To: <341188@nixpkgs.nixlore.dev>
References: <341188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341188/commits/c10dfce27892186d88a4604bae47f6d073198715
X-GitHub-Login: noaccOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

astartectl 24.5.0 updates go version, and it now compiles without issues
---
 pkgs/by-name/as/astartectl/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/as/astartectl/package.nix b/pkgs/by-name/as/astartectl/package.nix
index 361f77ff763f..a22f6bd598f1 100644
--- a/pkgs/by-name/as/astartectl/package.nix
+++ b/pkgs/by-name/as/astartectl/package.nix
@@ -7,10 +7,6 @@ buildGoModule rec {
   pname = "astartectl";
   version = "24.5.0";
 
-  # Workaround for go vendor failing
-  # https://github.com/astarte-platform/astartectl/pull/244
-  postPatch = "go mod edit -go=1.22";
-
   src = fetchFromGitHub {
     owner = "astarte-platform";
     repo = "astartectl";
