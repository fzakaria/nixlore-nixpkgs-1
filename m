From: "saiintbrisson" <saiintbrisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Wed, 30 Oct 2024 11:16:57 +0000
Message-ID: <352221.rc1822406609@nixpkgs.nixlore.dev>
In-Reply-To: <352221.patch.12bac8a7482d@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev> <352221.patch.12bac8a7482d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#discussion_r1822406609
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-azure-native.nix b/pkgs/tools/admin/pulumi-packages/pulumi-azure-native.nix
> @@ -4,15 +4,20 @@
> [...]
>    extraLdflags = [
>      "-X github.com/pulumi/${repo}/v2/provider/pkg/version.Version=${version}"
>    ];
> +  cmdGenPostConfigure = ''
> +    pushd ..
> +    cp versions/v2-lock.json provider/pkg/versionLookup/
> +    popd
> +  '';

Both builds require this file as it is embedded in a common file. Their makefile does this manually as well.
