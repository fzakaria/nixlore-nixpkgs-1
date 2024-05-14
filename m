From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Tue, 14 May 2024 07:44:43 +0000
Message-ID: <283813.rc1599537959@nixpkgs.nixlore.dev>
In-Reply-To: <283813.rc1598979111@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev> <283813.rc1598979111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1599537959
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -13,29 +12,21 @@
> [...]
> +  version = "2.0.0-unstable-2024-01-25";
>  
>    src = fetchFromGitHub {
>      owner = "ahrm";
>      repo = "sioyek";
> -    rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-GFZaTXJhoBB+rSe7Qk6H6FZJVXr3nO9XgM+LAbS4te4=";
> +    rev = "36cff8dbec4bebdab441c21d4128e01fb89b4237";

oh ok. Just fyi I've been using this [overlay](https://github.com/stephen-huan/nixos-config/blob/master/overlays/sioyek.nix) for the latest commit on the development branch and it seems to work

```nix
final: prev:

let
  self = prev.sioyek;
  sioyek' = self.overrideAttrs (previousAttrs: {
    src = final.fetchFromGitHub {
      owner = "ahrm";
      repo = "sioyek";
      rev = "b312fe0b7ae4b8125febef4467480367e0030665";
      sha256 = "sha256-0UCFp52mSEHFuH50FD+CrvmiR9SWfgqm8gUypX7gLG4=";
    };
    buildInputs = previousAttrs.buildInputs ++ [ final.qt6.qtspeech ];
    patches = [ ];
  });
in
{
  sioyek = final.qt6.callPackage sioyek'.override { };
}
```
(though have not tested extensively). I guess one of us can open a new pr once this one lands :p.
