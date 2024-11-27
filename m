From: "dukzcry2" <165763341+dukzcry2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSEnv: passthrough dconf database for programs
Date: Wed, 27 Nov 2024 14:52:04 +0000
Message-ID: <359595.patch.a9309aac7fb9@nixpkgs.nixlore.dev>
In-Reply-To: <359595@nixpkgs.nixlore.dev>
References: <359595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359595/commits/a9309aac7fb965faed7ed1d66ee719f076b2c1cc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index aecea0dd0612..339eedf60191 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -96,6 +96,7 @@ let
       "ssl/certs"
       "ca-certificates"
       "pki"
+      # Required for programs.dconf.profiles.user.databases to function.
       "dconf"
     ];
   in map (path: "/etc/${path}") files;
