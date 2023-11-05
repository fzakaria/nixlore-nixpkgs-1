From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vesktop: use a single store for all supported platforms
Date: Sun, 05 Nov 2023 22:09:59 +0000
Message-ID: <265659.rc1382659170@nixpkgs.nixlore.dev>
In-Reply-To: <265659.patch.cfc105bb59b5@nixpkgs.nixlore.dev>
References: <265659@nixpkgs.nixlore.dev> <265659.patch.cfc105bb59b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265659#discussion_r1382659170
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -16,27 +16,41 @@
> [...]
>        moreutils
>        nodePackages.pnpm
>      ];
>  
> +    pnpmPatch = builtins.toJSON {
> +      pnpm.supportedArchitectures = {
> +        os = ["linux"];
> +        cpu = ["x64" "arm64"];

```suggestion
        os = [ "linux" ];
        cpu = [ "x64" "arm64" ];
```
