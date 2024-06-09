From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mpv: adapt to the new mpv wrapper
Date: Sun, 09 Jun 2024 20:32:27 +0000
Message-ID: <318588.rc1632387386@nixpkgs.nixlore.dev>
In-Reply-To: <318588.patch.f862ae2e3137@nixpkgs.nixlore.dev>
References: <318588@nixpkgs.nixlore.dev> <318588.patch.f862ae2e3137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318588#discussion_r1632387386
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mpv.nix b/nixos/tests/mpv.nix
> @@ -12,7 +12,8 @@ in
>      {
>        environment.systemPackages = [
>          pkgs.curl
> -        (pkgs.wrapMpv pkgs.mpv-unwrapped {
> +        (pkgs.mpv-unwrapped.wrapper {
> +          mpv = pkgs.mpv-unwrapped;

I think this could be:
```suggestion
        (pkgs.mpv.override {
```
