From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 11:13:32 +0000
Message-ID: <422909.rc2188168580@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2188162843@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2188162843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2188168580
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
> @@ -0,0 +1,40 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Spam Filter Rules";
> +    homepage = "https://github.com/stalwartlabs/spam-filter";
> +    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;

Since both are free licenses, you can just make it a list with both.

I believe there's no way to force it to be interpreted as "OR". See https://github.com/NixOS/nixpkgs/issues/283706
