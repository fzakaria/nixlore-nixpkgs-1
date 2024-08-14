From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: init at 4.0.2
Date: Wed, 14 Aug 2024 09:01:51 +0000
Message-ID: <334559.rc1716564166@nixpkgs.nixlore.dev>
In-Reply-To: <334559@nixpkgs.nixlore.dev>
References: <334559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334559#discussion_r1716564166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifm-web/default.nix b/pkgs/by-name/if/ifm-web/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +in
> +stdenv.mkDerivation {
> +  pname = "ifm";
> +  inherit version src;
> +
> +  phases = "installPhase";

Please disable phases explicitly that are not required to run and cause issues. If we are running buildPhase with a no-op then this is not a problem.

Also where did you copy this from? We should update that source to remove this outdated advise.
