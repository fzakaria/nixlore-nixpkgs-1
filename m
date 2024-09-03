From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saml2aws: install shell completion
Date: Tue, 03 Sep 2024 12:34:41 +0000
Message-ID: <339219.rc1741985076@nixpkgs.nixlore.dev>
In-Reply-To: <339219.patch.b2654f9d8ee9@nixpkgs.nixlore.dev>
References: <339219@nixpkgs.nixlore.dev> <339219.patch.b2654f9d8ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339219#discussion_r1741985076
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
> @@ -13,19 +20,29 @@ buildGoModule rec {
> [...]
> +    "cmd/saml2aws"
> +  ];
>  
>    ldflags = [
>      "-X main.Version=${version}"
>    ];
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

See https://github.com/NixOS/nixpkgs/issues/308283
