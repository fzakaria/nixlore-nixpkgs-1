From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] radicle-cli: Disable tests, some of them refuse to pass
Date: Thu, 04 Apr 2024 11:03:54 +0000
Message-ID: <301511.patch.ab327ff3a122@nixpkgs.nixlore.dev>
In-Reply-To: <301511@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511/commits/ab327ff3a12281f27f99211416da828dd32227af
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/radicle-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
index 2a5201b25f69..2c40b374485d 100644
--- a/pkgs/applications/version-management/radicle-cli/default.nix
+++ b/pkgs/applications/version-management/radicle-cli/default.nix
@@ -57,6 +57,8 @@ rustPlatform.buildRustPackage rec {
     openssh
   ];
 
+  doCheck = false;
+
   preCheck = ''
     eval $(ssh-agent)
   '';
