From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.karousel: 0.12 -> 0.13
Date: Sat, 10 May 2025 14:57:35 +0000
Message-ID: <405797.rc2083215160@nixpkgs.nixlore.dev>
In-Reply-To: <405797.patch.86534aafc36a@nixpkgs.nixlore.dev>
References: <405797@nixpkgs.nixlore.dev> <405797.patch.86534aafc36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405797#discussion_r2083215160
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/karousel/default.nix b/pkgs/kde/third-party/karousel/default.nix
> @@ -10,17 +10,19 @@
> [...]
> -    hash = "sha256-BfEMLn49LN5e2TT0e9jPtfJNrvUC92D66HyvmDPJrV4=";
> +    hash = "sha256-kwj0G4px9Mmv2TdGJsRuj+29Qvg4ZfSYnxCDgf+54bg=";
>    };
>  
>    postPatch = ''
>      patchShebangs run-ts.sh
> +    substituteInPlace Makefile \
> +      --replace-fail "build: lint tests" "build: tests" \

The last \ is not necessary I guess? Doesn't really matter.
