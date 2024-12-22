From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcp385c-cupswrapper: init at 1.1.2
Date: Sun, 22 Dec 2024 15:48:43 +0000
Message-ID: <367380.rc1894976076@nixpkgs.nixlore.dev>
In-Reply-To: <367380.rc1894955134@nixpkgs.nixlore.dev>
References: <367380@nixpkgs.nixlore.dev> <367380.rc1894955134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367380#discussion_r1894976076
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcp385c-brprintconf/package.nix b/pkgs/by-name/dc/dcp385c-brprintconf/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      --replace-fail "/usr/$reldir/br%src" "/var/cache/cups/br%src"
> +  '';
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~marcin-serwin/brprintconf";
> +    description = "Decompiled source of brprintconf_dcp385c";

> That's true, but is sort of orthogonal to license. I can license a binary under the MIT license without providing source code, and while that makes my software non-free, it doesn't make the MIT license a non-free license.

Yeah, I noticed that but, as I understand it, the nixpkgs ecosystem doesn't have a way to express the "freeness"/source availability of a given package irrespective of its license. The `dcp385c-lpr` is definitely non-free software but if we change the EULA to be a free license it will be marked as free.
