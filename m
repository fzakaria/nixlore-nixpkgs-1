From: "pouya-abbassi" <pouya-abbassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Sun, 01 Dec 2024 20:08:55 +0000
Message-ID: <360236.rc1865001196@nixpkgs.nixlore.dev>
In-Reply-To: <360236.rc1864999335@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.rc1864999335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1865001196
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    TERMINFO=$out/share/terminfo make install PREFIX=$out
> +
> +    runHook postInstall
> +  '';

I tried `env.PREFIX = "/tmp";` and didn't work.
Your comment worked. Thanks!
