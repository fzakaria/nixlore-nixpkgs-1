From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Wed, 04 Mar 2026 16:09:59 +0000
Message-ID: <384728.rc2884687892@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2867957100@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2867957100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2884687892
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "xash3d-fwgs";
> +  version = "0-unstable-2026-02-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "FWGS";
> +    repo = "xash3d-fwgs";
> +    fetchSubmodules = true;

It looks like the eval CI does not like `filterSourceWith` for some reason. One alternative is to replace `fetchSubmodules` with `postCheckout` script that only fetches the necessary ones. This would also save some bandwidth. An example of this can be found in `rpcs3` package:

https://github.com/NixOS/nixpkgs/blob/8c809a146a140c5c8806f13399592dbcb1bb5dc4/pkgs/by-name/rp/rpcs3/package.nix#L59-L64
