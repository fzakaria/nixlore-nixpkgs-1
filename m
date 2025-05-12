From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Mon, 12 May 2025 16:48:40 +0000
Message-ID: <405753.rc2085077123@nixpkgs.nixlore.dev>
In-Reply-To: <405753.rc2083141395@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.rc2083141395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2085077123
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  postUnpack = ''
> +    cp ${docfile} source/sdl3/__doc__.py
> +  '';
> +
> +  patches = [
> +    ./no-network-requests.patch

> Does the setupHook make it work automatically for all users of the lib without having to remember to manually edit every package that uses pysdl3?

Yes, `setupHooks` would be executed for every package that simply lists `pysdl3` as a dependency.

> Either way, I'm not convinced there is that much value in auto-downloading when using nix?

I see your point. It would still be better if this patch had smaller surface but functionality-wise it's probably ok.
