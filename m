From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Tue, 17 Dec 2024 02:32:15 +0000
Message-ID: <364975.rc1887814671@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1887719291@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1887719291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887814671
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      A handy cheatsheet for quickly looking up ANSI escape codes.
> +      Perfect for developers working with terminal color codes and text formatting.
> +    '';
> +    homepage = "https://github.com/NewDawn0/ansi";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ NewDawn0 ];
> +    platforms = lib.platforms.all;

It compiles for Darwin and Linux systems and works. However, it seems to be the case that on Darwin systems it dynamically links libSystem.B.dylib (tested with otool -L), in contrast to the NixOS docker image I tested it on, does not seem to rely on dynamically linked libraries (tested with ldd). Therefore, I suggest leaving platforms.all in, with the Darwin libSystem linking patch as the optional string.
