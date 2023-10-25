From: "goofansu" <goofansu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish error when ``programs.fish.vendor.config.enable = true``
Date: Wed, 25 Oct 2023 01:55:43 +0000
Message-ID: <261777.c1778353839@nixpkgs.nixlore.dev>
In-Reply-To: <261777@nixpkgs.nixlore.dev>
References: <261777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261777#issuecomment-1778353839
X-GitHub-Login: goofansu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pbek oh sorry, my fault, the PR patch would need to be applied to nixpkgs as a whole, not the fzf source, you can do it like this though:
>
> ```nix
> pkgs.fzf.overrideAttrs (final: prev: {
>   postInstall = (prev.postInstall or "") + ''
>     cat << EOF > $out/share/fish/vendor_conf.d/load-fzf-key-bindings.fish
>       status is-interactive; or exit 0
>       fzf_key_bindings
>     EOF
>   '';
> });
> ```
@R-VdP Thanks, it works.

@pbek  Do you use home-manager? If so, it works like:
```nix
{ pkgs, ... }:

{
  programs.fzf = {
    enable = true;
    package = pkgs.fzf.overrideAttrs (final: prev: {
      postInstall = (prev.postInstall or "") + ''
        cat << EOF > $out/share/fish/vendor_conf.d/load-fzf-key-bindings.fish
          status is-interactive; or exit 0
          fzf_key_bindings
        EOF
      '';
    });
  };
}
```
