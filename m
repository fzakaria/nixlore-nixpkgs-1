From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix paths in secondary .desktop file
Date: Wed, 11 Jun 2025 02:47:31 +0000
Message-ID: <415715.rc2139086592@nixpkgs.nixlore.dev>
In-Reply-To: <415715.patch.096771ab625f@nixpkgs.nixlore.dev>
References: <415715@nixpkgs.nixlore.dev> <415715.patch.096771ab625f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415715#discussion_r2139086592
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
> @@ -219,6 +219,8 @@ stdenv.mkDerivation {
>        # Fix paths
>        substituteInPlace $out/share/applications/brave-browser.desktop \
>            --replace /usr/bin/brave-browser-stable $out/bin/brave
> +      substituteInPlace $out/share/applications/com.brave.Browser.desktop \
> +          --replace /usr/bin/brave-browser-stable $out/bin/brave

```suggestion
      substituteInPlace $out/share/applications/{brave-browser,com.brave.Browser}.desktop \
          --replace /usr/bin/brave-browser-stable $out/bin/brave
```

Also please change these to `--replace-fail` while you are at it. `--replace` is deprecated.
