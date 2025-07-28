From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 12:31:58 +0000
Message-ID: <418255.rc2236216895@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2236180619@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2236180619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236216895
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -388,7 +390,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      libxcrypt
> -    libcap
> +    (if withPam then libcap else libcap.override { usePam = false; })

Also not sure i agree: *Currently* it does the same, but if the default in `libcap` changes to not include pam by default, then i believe systemd should not override it to reenable it. This scenario is unlikely, especially with how tightly coupled these things are. But it is not quite the same. The way it is currently, we only forcefully disable PAM if it is disabled with systemd, we do not forcefully enable it if it is enabled for systemd.
