From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 03:16:24 +0000
Message-ID: <560397.rc3942808250@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3942808250
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906031624.5dCunomISnloo16UEBLjUyVHTuxo5BLiG4ZCIMTrCkw@z>

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace package.json \
> +      --replace-fail "project" "suwayomi-webui"
> +  '';
> +
> +  postBuild = ''
> +    npm run build-md5

You probably mean to use pnpm instead of npm here
