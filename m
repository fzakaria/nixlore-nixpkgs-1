From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fontconfig: 2.16.0 -> 2.16.2
Date: Wed, 23 Apr 2025 09:09:29 +0000
Message-ID: <401037.rc2055605702@nixpkgs.nixlore.dev>
In-Reply-To: <401037.rc2055430206@nixpkgs.nixlore.dev>
References: <401037@nixpkgs.nixlore.dev> <401037.rc2055430206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401037#discussion_r2055605702
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -24,11 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "https://www.freedesktop.org/software/fontconfig/release/${pname}-${version}.tar.xz";
> -    hash = "sha256-ajPcVVzJuosQyvdpWHjvE07rNtCvNmBB9jmx2ptu0iA=";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "fontconfig";
> +    repo = "fontconfig";
> +    tag = finalAttrs.version;
> +    hash = "sha256-R2y5H4JbtpCLRW7BvLXj5H6NrzVZf6+DsaQCuIhibzM=";

Thanks for sharing it! The URL looks working perfectly. :pray: 
So changed to tarball again in https://github.com/NixOS/nixpkgs/pull/401037/commits/b3bb63f4410df02280b31e5e1ca711c45bbfe73f.

And added a man pages checks in https://github.com/NixOS/nixpkgs/pull/401037/commits/f80a788128b2f8235b62f08cc1b4eed3077b308a.
