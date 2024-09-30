From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uppaal: init at 5.0.0
Date: Mon, 30 Sep 2024 22:21:14 +0000
Message-ID: <345571.rc1781848086@nixpkgs.nixlore.dev>
In-Reply-To: <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
References: <345571@nixpkgs.nixlore.dev> <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345571#discussion_r1781848086
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uppaal/package.nix b/pkgs/by-name/up/uppaal/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    chmod +x $out/lib/uppaal/uppaal
> +
> +    makeWrapper $out/lib/uppaal/uppaal $out/bin/uppaal \
> +      --set JAVA_HOME ${jdk17} \
> +      --set PATH $out/lib/uppaal:$PATH \
> +      --prefix _JAVA_OPTIONS " " -Dawt.useSystemAAFontSettings=lcd
> +
> +    copyDesktopItems

I believe this will add itself to the install hooks once your run them. Feel free to ignore if it doesn't though.

```suggestion
```
