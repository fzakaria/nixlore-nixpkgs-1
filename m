From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-metrics: init at 0.2.6
Date: Sun, 01 Jun 2025 15:19:33 +0000
Message-ID: <412961.rc2119248441@nixpkgs.nixlore.dev>
In-Reply-To: <412961.patch.8a7602273eab@nixpkgs.nixlore.dev>
References: <412961@nixpkgs.nixlore.dev> <412961.patch.8a7602273eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412961#discussion_r2119248441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-metrics/package.nix b/pkgs/by-name/gi/git-metrics/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pkg-config
> +    gitMinimal
> +  ];
> +
> +  checkFlags = [
> +    # requires git author information to be detectable

You mean `git config --global user.name ...`? We can set that in `preCheck`
