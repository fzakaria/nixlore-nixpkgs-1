From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell.nix: remove nixpkgs-review
Date: Wed, 15 Jan 2025 06:56:42 +0000
Message-ID: <373945.patch.651062bb0d2c@nixpkgs.nixlore.dev>
In-Reply-To: <373945@nixpkgs.nixlore.dev>
References: <373945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373945/commits/651062bb0d2c5bc4bd657fc5ca590be4247868e4
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current version of nixpkgs-review is 3.0.1 but the pinned version in
`shell.nix` is 2.12.0. This version doesn't work with the new CI and
seems to just post empty results when used with a github token.A

unlike nixfmt, nixpkgs-review doesn't need to be pinned
---
 shell.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/shell.nix b/shell.nix
index ecb444e75ec0..510692ed476b 100644
--- a/shell.nix
+++ b/shell.nix
@@ -32,8 +32,5 @@ curPkgs
     # The default formatter for Nix code
     # See https://github.com/NixOS/nixfmt
     nixfmt-rfc-style
-    # Helper to review Nixpkgs PRs
-    # See CONTRIBUTING.md
-    nixpkgs-review
   ];
 }
