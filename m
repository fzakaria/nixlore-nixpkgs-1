From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 21:54:50 +0000
Message-ID: <401584.rc2060938852@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2060902385@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2060902385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060938852
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "opencloud-desktop";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "opencloud-eu";
> +    repo = "desktop";
> +    tag = "v${version}";

okay I found this issue: https://github.com/NixOS/nixpkgs/issues/315337
at least based on reading through it, looks like finalAttrs have a really nice advantage over rec in this case with mkDerivation, thanks for pointing that out :)
