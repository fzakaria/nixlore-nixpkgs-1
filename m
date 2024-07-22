From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Mon, 22 Jul 2024 16:26:55 +0000
Message-ID: <303758.rc1686824115@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1685542093@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1685542093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1686824115
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    p11-kit
> +    postgresql
> +    gpgme
> +  ];
> +
> +  strictDeps = true;
> +
> +  prePatch = ''

`nativeBuildInputs`, `buildInputs` is  build phase. Which means, it should be listed after configure phase and before check phase. This should be obvious. I don't understand the difficulty here. So, I don't have a better hint. I think, you may need to re-read my previous messages. It should make sense.
