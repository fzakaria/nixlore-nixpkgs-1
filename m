From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Wed, 21 Feb 2024 22:22:41 +0000
Message-ID: <290458.rc1498385306@nixpkgs.nixlore.dev>
In-Reply-To: <290458.rc1498292885@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev> <290458.rc1498292885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#discussion_r1498385306
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libGLU
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/opt/furmark

Usually there is few to no reason to use `/opt` in Nixpkgs, since each application goes to its own dedicated root directory.

I am asking in the sense of "the upstream app searches for a directory inside /opt".
