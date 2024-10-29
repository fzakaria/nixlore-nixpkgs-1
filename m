From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchdog: init at 5.16
Date: Tue, 29 Oct 2024 07:30:46 +0000
Message-ID: <351037.rc1820241145@nixpkgs.nixlore.dev>
In-Reply-To: <351037.patch.bc7813e23410@nixpkgs.nixlore.dev>
References: <351037@nixpkgs.nixlore.dev> <351037.patch.bc7813e23410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351037#discussion_r1820241145
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdog/package.nix b/pkgs/by-name/wa/watchdog/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "5.16";
> +  pname = "watchdog";
> +  src = fetchzip {
> +    url = "mirror://sourceforge/watchdog/watchdog-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-ecXsnPvAhlRB8jiTgK+i1j6m/0idNqmzjSqi6UGCydE=";
> +  };
> +  makeFlags = [
> +    "CONFIG_FILENAME:=${placeholder "out"}/etc/watchdog.conf"

Does this prevent user from configuring in e.g. `/etc/watchdog.conf`? Have you tested that?
