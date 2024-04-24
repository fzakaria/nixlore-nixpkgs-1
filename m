From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: init at 0.27.0
Date: Wed, 24 Apr 2024 18:35:20 +0000
Message-ID: <306589.rc1578347783@nixpkgs.nixlore.dev>
In-Reply-To: <306589.patch.9507e176ae0a@nixpkgs.nixlore.dev>
References: <306589@nixpkgs.nixlore.dev> <306589.patch.9507e176ae0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306589#discussion_r1578347783
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    homepage = "https://creativeprojects.github.io/resticprofile/";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      lgpl3 # bash shell completion
> +    ];
> +    mainProgram = "resticprofile";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.all;

This should not be `all`, as that includes really strange platforms like wasm and m68k. You should make this more specific.
