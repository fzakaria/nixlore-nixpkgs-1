From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.LanguageClient-neovim: move out of vim generated
Date: Fri, 20 Dec 2024 08:09:22 +0000
Message-ID: <366714.r2516993077@nixpkgs.nixlore.dev>
In-Reply-To: <366714@nixpkgs.nixlore.dev>
References: <366714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366714#pullrequestreview-2516993077
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like `nix-update` doesn't really work (look at the version)


Result of `nix-update vimPlugins.LanguageClient-neovim.LanguageClient-neovim-bin`:

```diff
diff --git a/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix b/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix
index af3f0dc7018b..23c7d521192f 100644
--- a/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix
@@ -6,19 +6,19 @@
   vimUtils,
 }:
 let
-  version = "0.1.161";
+  version = "binary-0.1.161-x86_64-unknown-linux-musl";
   LanguageClient-neovim-src = fetchFromGitHub {
     owner = "autozimu";
     repo = "LanguageClient-neovim";
     rev = version;
-    sha256 = "Z9S2ie9RxJCIbmjSV/Tto4lK04cZfWmK3IAy8YaySVI=";
+    sha256 = "sha256-N5iN6p4vByCYnEjRqhwuhkNezn5jiFJ4kjfs+Zc6mjg=";
   };
   LanguageClient-neovim-bin = rustPlatform.buildRustPackage {
     pname = "LanguageClient-neovim-bin";
     inherit version;
     src = LanguageClient-neovim-src;
 
-    cargoHash = "sha256-H34UqJ6JOwuSABdOup5yKeIwFrGc83TUnw1ggJEx9o4=";
+    cargoHash = "sha256-ekI5JC5Lg5tZKl0pf8ZE85DuI+MmhisokwWthNl901E=";
   };
 in
 vimUtils.buildVimPlugin {
```
