From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dogedns: init at 0.2.6
Date: Sat, 20 Apr 2024 11:59:15 +0000
Message-ID: <305139.rc1573262014@nixpkgs.nixlore.dev>
In-Reply-To: <305139.patch.6ec76d93988e@nixpkgs.nixlore.dev>
References: <305139@nixpkgs.nixlore.dev> <305139.patch.6ec76d93988e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305139#discussion_r1573262014
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dogedns/package.nix b/pkgs/by-name/do/dogedns/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  patches = [
> +    # remove date info to make the build reproducible
> +    # remove commit hash to avoid dependency on git and the need to keep `.git`
> +    ./remove-date-info.patch
> +  ];
> +
> + postInstall = ''

Would be better to put this after `buildInputs`
