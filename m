From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sun, 29 Mar 2026 10:04:44 +0000
Message-ID: <390356.rc3005976117@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3005976117
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    install -m644 $out/share/gaiasky/gaiasky.6 $out/share/man/man6/
> +
> +    substituteInPlace $out/share/applications/gaiasky.desktop \
> +      --replace-fail "Icon=/opt/gaiasky/gs_icon.svg" "Icon=gaiasky"
> +
> +    makeWrapper $out/share/gaiasky/gaiasky \
> +      $out/bin/gaiasky \
> +      --set JAVA_HOME ${jdk25} \

`jdk` should only be used in the build env, so you need to put `jre` here instead.
