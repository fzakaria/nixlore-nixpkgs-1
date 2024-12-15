From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 15 Dec 2024 16:55:00 +0000
Message-ID: <309327.rc1885766219@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1882986362@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1882986362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1885766219
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    else if wrapper != null then
> +      wrapper
> +    else
> +      "";
> +
> +  miniinstaller-wrapper =
> +    if miniinstallerWrapper == null then
> +      (writeShellScript "miniinstaller-wrapper" "${miniinstaller-fhs}/bin/${miniinstaller-fhs.name} -c \"$@\"")

Can you elaborate? Doesn't exec replace the shell completely? We would still need to pass the argument somehow right as `exec foobar abc` would have the issues of not actually running it.  `exec foobar -c`?  Instead?
