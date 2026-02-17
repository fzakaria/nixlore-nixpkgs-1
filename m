From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ssh: enable auto-update
Date: Tue, 17 Feb 2026 22:32:25 +0000
Message-ID: <384200.rc2819388037@nixpkgs.nixlore.dev>
In-Reply-To: <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
References: <384200@nixpkgs.nixlore.dev> <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384200#discussion_r2819388037
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
> @@ -2,32 +2,40 @@
> [...]
> +    rev = version;
> +    hash = "sha256-koH/M3Izyjz09SO29TF3+zWIgCxwZn024FDQPSLn1FY=";
>    };
>  
>    nativeBuildInputs = [ hareHook ];
>  
> -  makeFlags = [ "PREFIX=${builtins.placeholder "out"}" ];
> +  makeFlags = [ "PREFIX=$(out)" ];

This is worse, `placeholder "out"` is safer because it can't be changed inside Makefile, unlike the `out` variable.
