From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildVimPlugin: init doCheck to default ? true
Date: Wed, 11 Dec 2024 22:52:22 +0000
Message-ID: <364378.patch.5f1b14cd4273@nixpkgs.nixlore.dev>
In-Reply-To: <364378@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378/commits/5f1b14cd427305733cae566dfe71490dff04e27c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first tried with config.doCheckByDefault but it's false by default and
I do want to enable the nvimRequireChecks by default.
---
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index ac5fb20e183b..e95438a37cb2 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -20,6 +20,7 @@
       path ? ".",
       addonInfo ? null,
       meta ? { },
+      doCheck ? true,
       ...
     }@attrs:
     let
@@ -30,6 +31,7 @@
 
           __structuredAttrs = true;
           inherit
+            doCheck
             unpackPhase
             configurePhase
             buildPhase
