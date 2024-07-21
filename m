From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sun, 21 Jul 2024 17:49:23 +0000
Message-ID: <319576.rc1685785356@nixpkgs.nixlore.dev>
In-Reply-To: <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev> <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#discussion_r1685785356
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -545,6 +545,53 @@
> [...]
> +      inherit version src;
> +
> +      nativeBuildInputs = [
> +        rustPackage
> +      ];
> +
> +      buildPhase = ''
> +        cp ${rustPackage}/lib/cord.${extension} cord.${extension}

I think you forgot to change the commit description after the squish as it has all those `refactor` comments. Can you remove them?

While you're at it, can you also change this `cp` to `install` to make things more consistent?

```suggestion
        install -D ${rustPackage}/lib/cord.${extension} cord.${extension}
```
