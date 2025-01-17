From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell.nix: remove nixpkgs-review
Date: Fri, 17 Jan 2025 08:37:04 +0000
Message-ID: <373945.c2597703320@nixpkgs.nixlore.dev>
In-Reply-To: <373945@nixpkgs.nixlore.dev>
References: <373945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373945#issuecomment-2597703320
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe pull `nixpkgs-review` from `curPkgs` ? [edit] except this is problematic on staging branches

```diff
diff --git a/shell.nix b/shell.nix
index ecb444e75ec0..18f5a60eca8b 100644
--- a/shell.nix
+++ b/shell.nix
@@ -28,12 +28,13 @@ let
 in
 curPkgs
 // pkgs.mkShellNoCC {
-  packages = with pkgs; [
+  packages = (with pkgs; [
     # The default formatter for Nix code
     # See https://github.com/NixOS/nixfmt
     nixfmt-rfc-style
+  ]) ++ (with curPkgs; [
     # Helper to review Nixpkgs PRs
     # See CONTRIBUTING.md
     nixpkgs-review
-  ];
+  ]);
 }
```
?
