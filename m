From: "Velnbur" <Velnbur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 07 Apr 2025 09:28:37 +0000
Message-ID: <395169.c2782685298@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2782685298
X-GitHub-Login: Velnbur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case with `emacs-overlay`, `emacs-git`, issue isn't fixed by turning off native compilation

EDIT: code added

    Code for emacs package
### Emacs Definition

  ```nix
  { lib, fetchpatch, fetchFromGitHub, emacs-src, emacs-git, emacsPackagesFor, emacsPackages, nodejs, callPackage }:
  let
    patches = [
      # Fix OS window role (needed for window managers like yabai)
      (fetchpatch {
        url =
          "https://raw.githubusercontent.com/d12frosted/homebrew-emacs-plus/master/patches/emacs-28/fix-window-role.patch";
        sha256 = "sha256-+z/KfsBm1lvZTZNiMbxzXQGRTjkCFO4QPlEK35upjsE=";
      })
      # Enable rounded window with no decoration
      (fetchpatch {
        url =
          "https://raw.githubusercontent.com/d12frosted/homebrew-emacs-plus/master/patches/emacs-30/round-undecorated-frame.patch";
        sha256 = "sha256-uYIxNTyfbprx5mCqMNFVrBcLeo+8e21qmBE3lpcnd+4=";
      })
      # Make Emacs aware of OS-level light/dark mode
      (fetchpatch {
        url =
          "https://raw.githubusercontent.com/d12frosted/homebrew-emacs-plus/master/patches/emacs-30/system-appearance.patch";
        sha256 = "sha256-oM6fXdXCWVcBnNrzXmF0ZMdp8j0pzkLE66WteeCutv8=";
      })
    ];
  
    src = emacs-src;
  
    filterBytecompReverPatch = patch:
      lib.strings.hasSuffix (patch.name or (toString patch))
        "bytecomp-revert.patch";
  
    emacs = emacs-git.overrideAttrs (old: {
      name = "emacs";
  
      inherit src;
      version = src.shortRev;
  
      withPgtk = true;
      withSQLite3 = true;
      withWebP = true;
      withTreeSitter = true;
      withNativeCompilation = false; # change when https://github.com/NixOS/nixpkgs/issues/395169 is fixed
      patches = (lib.filter filterBytecompReverPatch old.patches) ++ patches;
    });
    treesitGrammars = (emacsPackagesFor emacs).treesit-grammars.with-all-grammars;
  in
  {
    inherit treesitGrammars;
  
    emacs = (emacsPackagesFor emacs).emacsWithPackages (epkgs:
      (with epkgs; [
        editorconfig
        minions
        magit
        perspective
        projectile
        forge
        vertico
        consult
        marginalia
        all-the-icons
        company
        org-modern
        org-roam
        org-ref
        which-key
        dotenv-mode
        envrc
        nano-modeline
        treesitGrammars
        flycheck
        flycheck-projectile
        nix-ts-mode
        orderless
        reverse-im
        yasnippet
        yasnippet-snippets
        gptel
        separedit
        kaolin-themes
        pdf-tools
        auctex
        helpful
        sage-shell-mode
      ]));
  }
  ```
