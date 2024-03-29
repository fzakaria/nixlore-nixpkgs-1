From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Fri, 29 Mar 2024 18:58:14 +0000
Message-ID: <299647.rc1544785803@nixpkgs.nixlore.dev>
In-Reply-To: <299647.rc1544635342@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev> <299647.rc1544635342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#discussion_r1544785803
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;
> +  };
> +
> +  enableParallelBuilding = true;
> +  enableParallelChecking = false; # fails sometimes
> +
> +  setupHooks = [
> +    ../../../build-support/setup-hooks/role.bash

I am cogitating  to write a dummy package that installs those scripts at Nix Store.
