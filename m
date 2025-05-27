From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: run tests
Date: Tue, 27 May 2025 20:37:38 +0000
Message-ID: <411442.rc2110180897@nixpkgs.nixlore.dev>
In-Reply-To: <411442.patch.b968728d60d8@nixpkgs.nixlore.dev>
References: <411442@nixpkgs.nixlore.dev> <411442.patch.b968728d60d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411442#discussion_r2110180897
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
> @@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
>  
>    nativeCheckInputs = [ perl ];
>  
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

This logic is unnecessary, it's already performed by `mkDerivation`, see [the manual](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-doCheck).
```suggestion
  doCheck = true;
```
