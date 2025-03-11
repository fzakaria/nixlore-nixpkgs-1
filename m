From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-source: init at 7.46.0
Date: Tue, 11 Mar 2025 22:30:23 +0000
Message-ID: <388586.rc1990208525@nixpkgs.nixlore.dev>
In-Reply-To: <388586.patch.4b91de61410a@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev> <388586.patch.4b91de61410a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586#discussion_r1990208525
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +
> +  patches = lib.optional (!withAppleEmojis) (
> +    replaceVars ./replace-apple-emoji-with-noto-emoji.patch {
> +      noto-emoji-pngs = "${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png";
> +    }
> +  );
> +
> +  pnpmDeps = pnpm.fetchDeps {

Technically you need two hashes here, depending on the value of `withAppleEmojis`
