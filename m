From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-user-stars: init at 0-unstable-2021-11-15
Date: Fri, 08 Aug 2025 05:37:28 +0000
Message-ID: <413191.rc2261978461@nixpkgs.nixlore.dev>
In-Reply-To: <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
References: <413191@nixpkgs.nixlore.dev> <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413191#discussion_r2261978461
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-user-stars/package.nix b/pkgs/by-name/gh/gh-user-stars/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -Dm644 $src/libs.sh $out/share/libs.sh
> +    install -Dm755 $src/gh-user-stars $out/bin/gh-user-stars
> +    sed -i 's|libs.sh|../share/libs.sh|' $out/bin/gh-user-stars
> +    sed -i 's|''${extensionPath}/pid|/tmp/gh-user-stars-pid|g' $out/bin/gh-user-stars
> +  '';

```suggestion

  runHook postInstall
  '';
```
