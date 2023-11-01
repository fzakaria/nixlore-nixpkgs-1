From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buuf-icon-theme: init at 3.45
Date: Wed, 01 Nov 2023 19:12:53 +0000
Message-ID: <264867.rc1379204529@nixpkgs.nixlore.dev>
In-Reply-To: <264867.patch.072c69cc22f8@nixpkgs.nixlore.dev>
References: <264867@nixpkgs.nixlore.dev> <264867.patch.072c69cc22f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264867#discussion_r1379204529
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/buuf-icon-theme/default.nix b/pkgs/data/icons/buuf-icon-theme/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenvNoCC, fetchurl }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "buuf-icon-theme";
> +  version = "3.45";
> +
> +  src = fetchurl {

I believe the correct fetcher in this case would be `fetchzip`

```suggestion
  src = fetchzip {
```
