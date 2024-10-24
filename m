From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 24 Oct 2024 19:00:32 +0000
Message-ID: <319591.rc1815568099@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1815568099
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +      mkdir -p $out
> +      cp -r firmware{,_axoloti_legacy} $out
> +
> +      runHook postInstall
> +    '';
> +  };
> +in
> +stdenv.mkDerivation rec {

Please try to avoid `rec`:

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
