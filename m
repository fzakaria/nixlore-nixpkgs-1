From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forecast: init at 0-unstable-2024-09-23
Date: Sat, 14 Sep 2024 03:03:54 +0000
Message-ID: <340297.rc1759652696@nixpkgs.nixlore.dev>
In-Reply-To: <340297.patch.7e8325354ef2@nixpkgs.nixlore.dev>
References: <340297@nixpkgs.nixlore.dev> <340297.patch.7e8325354ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340297#discussion_r1759652696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # COSMIC applications now uses vergen for the About page
> +    # Update the COMMIT_DATE to match when the commit was made
> +    VERGEN_GIT_COMMIT_DATE = commitDate;
> +    VERGEN_GIT_SHA = src.rev;
> +  };
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/${meta.mainProgram} \

This is similar to overusing pname and since it does not need to be variable, we shouldn't overcomplicate things
