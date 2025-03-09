From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Sun, 09 Mar 2025 09:34:57 +0000
Message-ID: <388391.rc1986265464@nixpkgs.nixlore.dev>
In-Reply-To: <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
References: <388391@nixpkgs.nixlore.dev> <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388391#discussion_r1986265464
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmixer/package.nix b/pkgs/by-name/rs/rsmixer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = {
> +    description = "TUI PulseAudio volume mixer";
> +    homepage = "https://github.com/jantap/rsmixer";
> +    license = lib.licenses.mit;
> +    mainProgram = "rsmixer";
> +    maintainers = with lib.maintainers; [ louis-thevenet ];
> +  };

I think `meta.platforms` should be specified to be `lib.platforms.unix`. Otherwise it defaults to `all` and I don't think this works on windows.
