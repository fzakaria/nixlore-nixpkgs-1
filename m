From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Tue, 02 Apr 2024 04:15:11 +0000
Message-ID: <300703.rc1547113267@nixpkgs.nixlore.dev>
In-Reply-To: <300703.patch.fba585953a0b@nixpkgs.nixlore.dev>
References: <300703@nixpkgs.nixlore.dev> <300703.patch.fba585953a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703#discussion_r1547113267
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-information/package.nix b/pkgs/by-name/ca/cargo-information/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +

```suggestion
postFixup = ''
  wrapProgram $out/bin/cargo-info \
    --prefix PATH : ${lib.makeBinPath [ rustc ]}
'';
```

```
=> cargo-info info libadwaita
error: could not execute process `rustc -vV` (never executed)

Caused by:
  No such file or directory (os error 2)
```
