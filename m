From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:19:43 +0000
Message-ID: <328519.rc1684987404@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189282411@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189282411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1684987404
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,87 @@
> +{ fetchFromGitHub
> +, stdenv
> +, lib
> +, go
> +, ...
> +}:
> +stdenv.mkDerivation rec {

Use of `finalAttrs` is preferred over `rec` where possible. Remember to close the newly opened parenthesis at the end of the file:
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
