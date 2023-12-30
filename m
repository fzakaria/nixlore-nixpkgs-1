From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Sat, 30 Dec 2023 01:36:29 +0000
Message-ID: <277633.rc1438455002@nixpkgs.nixlore.dev>
In-Reply-To: <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1438455002
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -95,6 +95,40 @@ in
> [...]
> +            '';
> +          };
> +        };
> +        config = {
> +          # Generally default to slightly faster than default compression
> +          # levels under the assumption that most of the building will be done
> +          # for development and release builds will be customized.
> +          level = lib.mkDefault {

I'm assuming we set the default compression level here instead of in the option definition since the value that gets passed to the compression tool depends on the tool itself. Since we don't set the default value in the option, can we use `mkOptionDefault` here to allow users to still use `mkDefault`?
