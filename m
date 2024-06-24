From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary: init at 0.3
Date: Mon, 24 Jun 2024 09:37:31 +0000
Message-ID: <322087.rc1650688391@nixpkgs.nixlore.dev>
In-Reply-To: <322087.rc1650305758@nixpkgs.nixlore.dev>
References: <322087@nixpkgs.nixlore.dev> <322087.rc1650305758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322087#discussion_r1650688391
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = {
> +    description = "Small and simple app to convert numbers to a different base";
> +    homepage = "https://github.com/fizzyizzy05/binary";
> +    changelog = "https://github.com/fizzyizzy05/binary/releases/tag/${src.rev}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    mainProgram = "binary";
> +    platforms = lib.platforms.linux;

nothing is explicitly stated upstream, but judging by the meson project installing files and running checks specific to linux without accounting for other platforms, it seems to be the only supported one. i don't see much reason to expand support here when this is the case
