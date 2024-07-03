From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outguess: init at 0.4
Date: Wed, 03 Jul 2024 15:05:57 +0000
Message-ID: <323310.rc1664354371@nixpkgs.nixlore.dev>
In-Reply-To: <323310.rc1663529164@nixpkgs.nixlore.dev>
References: <323310@nixpkgs.nixlore.dev> <323310.rc1663529164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323310#discussion_r1664354371
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outguess/package.nix b/pkgs/by-name/ou/outguess/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "resurrecting-open-source-projects";
> +    repo = "outguess";
> +    rev = version;
> +    hash = "sha256-yv01jquPTnVk9fd1tqAt1Lxis+ZHZqdG3NiTFxfoXAE=";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake ];

It worked, just needed to add `configureFlags = [ "--with-generic-jconfig" ];`
