From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Wed, 23 Apr 2025 12:05:55 +0000
Message-ID: <401089.rc2055902340@nixpkgs.nixlore.dev>
In-Reply-To: <401089.patch.9e60f372c3a5@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev> <401089.patch.9e60f372c3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#discussion_r2055902340
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openimageio/2.nix b/pkgs/by-name/op/openimageio/2.nix
> @@ -0,0 +1,15 @@
> +{ fetchFromGitHub, openimageio }:
> +
> +openimageio.overrideAttrs (
> +  finalAttrs: prevAttrs: {
> +    name = "${prevAttrs.pname}-${finalAttrs.version}";

I suppose `finalAttrs.pname` would also work here (no strong preference either way, but it would remove the need for `prevAttrs` param).
