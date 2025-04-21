From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 08:29:06 +0000
Message-ID: <400430.rc2052129394@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052083684@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052083684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052129394
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apparmor-teardown/package.nix b/pkgs/by-name/ap/apparmor-teardown/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    # shellcheck source=/dev/null
> +    . ${apparmor-parser}/lib/apparmor/rc.apparmor.functions
> +    remove_profiles
> +    exit 0
> +  '';
> +
> +  meta = {
> +    inherit (libapparmor.meta) maintainers;

Problem with that: that would override meta.mainProgram
