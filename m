From: "michaelBelsanti" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnvBubblewrap: bind /etc/dconf
Date: Mon, 30 Dec 2024 02:08:46 +0000
Message-ID: <369279.patch.2d1c6aadb7f9@nixpkgs.nixlore.dev>
In-Reply-To: <369279@nixpkgs.nixlore.dev>
References: <369279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369279/commits/2d1c6aadb7f9ced96d1af7cb4893659033184775
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows custom dconf profiles to be opened
---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 3a340c4766c4..12881e4a0bac 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -124,6 +124,8 @@ let
         "ssl/certs"
         "ca-certificates"
         "pki"
+        # Custom dconf profiles
+        "dconf"
       ];
     in
     map (path: "/etc/${path}") files;
