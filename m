From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.109.0 -> 1.114.0
Date: Mon, 11 Mar 2024 14:32:28 +0000
Message-ID: <292611.rc1519824103@nixpkgs.nixlore.dev>
In-Reply-To: <292611.rc1519736744@nixpkgs.nixlore.dev>
References: <292611@nixpkgs.nixlore.dev> <292611.rc1519736744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292611#discussion_r1519824103
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -136,8 +136,6 @@ stdenv.mkDerivation rec {
>      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
>        --set-rpath "${newLibpath}" \
>        $opt/resources/app/ppm/bin/node
> -    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -      $opt/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux

Thank you for the review!

> I see `opt/Pulsar/resources/app.asar.unpacked/node_modules/symbol-provider-ctags/vendor/ctags-linux` exists, should it be patchelf'ed?

Indeed I seem to have missed this... I think it would be better to still patch it at the new location; let me address this in a follow-up commit. It's easy for me to miss these kinds of issues as I am not running NixOS but nix as a package manager on an FHS, so the bug might be hidden from me haha

**Update:** done and rebased, waiting for ofborg and my `nixpkgs-review`...
