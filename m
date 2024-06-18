From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Tue, 18 Jun 2024 13:16:42 +0000
Message-ID: <316731.rc1644450965@nixpkgs.nixlore.dev>
In-Reply-To: <316731.patch.38649d653654@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.patch.38649d653654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1644450965
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-X main.NuvBranch=${branch}"
> +  ];
> +
> +  # false because tests require some modifications inside nix-env
> +  doCheck = false;
> +
> +  postInstall = let
> +    nuv-bin = pkgs.symlinkJoin {

This is probably my fault for using it in the earlier suggestion. As a rule of thumb, `pkgs` should never be included in package expressions like these. Remember to swap the import from `pkgs` to `symlinkJoin` up at the top.

```suggestion
    nuv-bin = symlinkJoin {
```
