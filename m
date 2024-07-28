From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/direnv: Add myself as maintainer, format, add enable{Bash.Fish.Zsh}Integration options
Date: Sun, 28 Jul 2024 05:04:19 +0000
Message-ID: <330498.rc1694061284@nixpkgs.nixlore.dev>
In-Reply-To: <330498.patch.ee3da00d5928@nixpkgs.nixlore.dev>
References: <330498@nixpkgs.nixlore.dev> <330498.patch.ee3da00d5928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330498#discussion_r1694061284
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -3,9 +3,18 @@
> [...]
>    cfg = config.programs.direnv;
> -in {
> +  enabledOption =
> +    x:
> +    lib.mkEnableOption x
> +    // {
> +      default = true;
> +      example = "false";

```suggestion
      example = false;
```
