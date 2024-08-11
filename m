From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2024-08-05
Date: Sun, 11 Aug 2024 11:56:42 +0000
Message-ID: <332408.rc1712971146@nixpkgs.nixlore.dev>
In-Reply-To: <332408.rc1712906502@nixpkgs.nixlore.dev>
References: <332408@nixpkgs.nixlore.dev> <332408.rc1712906502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332408#discussion_r1712971146
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -2555,12 +2555,12 @@
> [...]
> +    version = "0.0.0+rev=b817500";
>      src = fetchFromGitHub {
>        owner = "derekstride";
>        repo = "tree-sitter-sql";
> -      rev = "a9664463580473e92d8f5e29fa06fb1be88752af";
> -      hash = "sha256-0SY6dOofB+zv4xa7oXabEoUZd5NUV1NHhB+Jx6m137I=";
> +      rev = "b8175006d9c8120d41cf40a4ef3711bbbbc08973";
> +      hash = "sha256-idQB8Wqw7lvU192y7+UgFvcwlmY71/mu9jJ4hRc4ud4=";

I tried to reproduce the failure but wasn't able to...
```
trying https://github.com/derekstride/tree-sitter-sql/archive/b8175006d9c8120d41cf40a4ef3711bbbbc08973.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  806k  100  806k    0     0   647k      0  0:00:01  0:00:01 --:--:-- 1064k
evaling implicit 'postFetch' string hook
unpacking source archive /build/b8175006d9c8120d41cf40a4ef3711bbbbc08973.tar.gz
calling 'unpackCmd' function hook '_defaultUnpack' /build/b8175006d9c8120d41cf40a4ef3711bbbbc08973.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/5fksaff7shpb8qwxa01mf43ybivvdbww-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-idQB8Wqw7lvU192y7+UgFvcwlmY71/mu9jJ4hRc4ud4=
```
