From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.7.0 -> 1.7.5
Date: Sun, 03 Nov 2024 11:29:45 +0000
Message-ID: <344895.rc1826960713@nixpkgs.nixlore.dev>
In-Reply-To: <344895.patch.d1b841519ccf@nixpkgs.nixlore.dev>
References: <344895@nixpkgs.nixlore.dev> <344895.patch.d1b841519ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344895#discussion_r1826960713
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapacitor/package.nix b/pkgs/by-name/ka/kapacitor/package.nix
> @@ -40,39 +43,41 @@ let
> [...]
> -    cargoHash = "sha256-oAMoGGdR0QEjSzZ0/J5J9s/ekSlryCcRBSo5N2r70Ko=";
> +    cargoHash = "sha256-yIYeJvLe+L72ZyuQ2AK6l4HGSF/tgCyGQsXEOWUXDn0=";
>      nativeBuildInputs = [ rustPlatform.bindgenHook ];
>      buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
>      pkgcfg = ''
>        Name: flux
> -      Version: ${libflux_version}
> +      Version: v${libflux_version}

I don't think this is correct. All pkg-config files I have checked do not have a prefix like this.

```suggestion
      Version: ${libflux_version}
```
