From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revup: refactor
Date: Mon, 13 May 2024 23:14:46 +0000
Message-ID: <307451.rc1599197594@nixpkgs.nixlore.dev>
In-Reply-To: <307451.patch.ad383c8ee548@nixpkgs.nixlore.dev>
References: <307451@nixpkgs.nixlore.dev> <307451.patch.ad383c8ee548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307451#discussion_r1599197594
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revup/package.nix b/pkgs/by-name/re/revup/package.nix
> @@ -2,65 +2,70 @@
> [...]
> -python3.pkgs.buildPythonPackage {
> -  inherit pname version src;
> +  attrset = {
> +    pname = "revup";
> +    version = "0.2.1";
> +
> +    src = fetchPypi {
> +      inherit (attrset) pname version;

there never was any `rec`, but this inherit is AFAIU recursive
