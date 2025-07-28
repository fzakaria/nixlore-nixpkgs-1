From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 12:25:01 +0000
Message-ID: <418255.rc2236191030@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2236166968@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2236166968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236191030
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

The switch to lastlog2 was planned for a while, just, noone actually did it yet because that needs module changes. I can file a ticket, sure. But the old lastlog and lastlog2 are not mutually exclusive, so if we do that switch we don't immediately need to disable old lastlog. Maybe `TODO: remove after switch to lastlog2` would have been a better comment...
