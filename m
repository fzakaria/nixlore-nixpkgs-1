From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shh: init at 2025.4.12
Date: Thu, 17 Apr 2025 07:55:45 +0000
Message-ID: <396491.rc2048439933@nixpkgs.nixlore.dev>
In-Reply-To: <396491.rc2041110682@nixpkgs.nixlore.dev>
References: <396491@nixpkgs.nixlore.dev> <396491.rc2041110682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396491#discussion_r2048439933
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    homepage = "https://github.com/desbma/shh";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    mainProgram = "shh";
> +    maintainers = with maintainers; [
> +      erdnaxe
> +      kuflierl
> +    ];

It is to avoid nesting `with`. `with` is a convenient shorthand, but it doesn't guarantee the variable comes from expanded set.

For example,

```
meta = with lib; {
  maintainers = with maintainers; [ literalMD ];
}
```

Another problem is introduction of `finalAttrs`:

```
stdenv.mkDerivation rec {
  version = 0.2.3;

  meta = with lib; {
    changelog = "https://example.com/something/something/${version}";
  };
}
```

can be changed to

```
stdenv.mkDerivation (finalAttrs: {
  version = 0.2.3;

  meta = with lib; {
    changelog = "https://example.com/something/something/${version}";
  };
})
```

and "version" is actually `lib.version` here.
