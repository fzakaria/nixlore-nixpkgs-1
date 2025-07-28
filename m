From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tg-timer: init at 0.7.0
Date: Mon, 28 Jul 2025 14:35:02 +0000
Message-ID: <425278.rc2236753517@nixpkgs.nixlore.dev>
In-Reply-To: <425278.patch.b0e56fb99b48@nixpkgs.nixlore.dev>
References: <425278@nixpkgs.nixlore.dev> <425278.patch.b0e56fb99b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425278#discussion_r2236753517
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tg-timer/package.nix b/pkgs/by-name/tg/tg-timer/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    xvfb-run
> +  ];
> +  checkPhase = ''
> +    xvfb-run -s '-screen 0 800x600x24' \

add `runHook {pre,post}Check`
