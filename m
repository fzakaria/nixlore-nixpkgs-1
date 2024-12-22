From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcp385c-cupswrapper: init at 1.1.2
Date: Sun, 22 Dec 2024 17:24:33 +0000
Message-ID: <367380.rc1895001844@nixpkgs.nixlore.dev>
In-Reply-To: <367380.rc1894955134@nixpkgs.nixlore.dev>
References: <367380@nixpkgs.nixlore.dev> <367380.rc1894955134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367380#discussion_r1895001844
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

Sure, but that just seems like a workaround to me since there are no unfree licenses present in the package. This would also be needed by nearly every package using this license since its purpose is to distribute proprietary software.

Personally, I'd rather leave it as unfree regardless of the unclear commercial rights. It's not approved by FSF or OSI and it will likely never be. We can add a comment near it which summarizes this conversation. If someone needs to override this then it's always possible to do `brotherEula // { free = true; }` and this will be less work than adding `lib.licenses.unfree` everywhere else.
