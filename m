From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 12:35:31 +0000
Message-ID: <418255.rc2236231471@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2236166968@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2236166968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236231471
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -2,97 +2,116 @@
> [...]
> -    # The module is deprecated. We re-enable it explicitly until NixOS
> -    # module stops using it.
> -    "--enable-lastlog"
> +  mesonAutoFeatures = "auto";
> +  mesonFlags = [
> +    (lib.mesonEnable "logind" stdenv.buildPlatform.isLinux)
> +    (lib.mesonEnable "audit" stdenv.buildPlatform.isLinux)
> +    (lib.mesonEnable "pam_lastlog" true) # TODO: switch to pam_lastlog2

We had work on `lastlog2` in https://github.com/NixOS/nixpkgs/pull/282337, and it seems our `util-linux` is new enough to now contain the `lastlog2` code (i have not checked whether we enable the build though). I can try how far i get with that, but that is an orthogonal change (should not block this PAM update)
