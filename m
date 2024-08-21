From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byedpi: init at 0.13.1
Date: Wed, 21 Aug 2024 18:27:10 +0000
Message-ID: <336363.rc1725533461@nixpkgs.nixlore.dev>
In-Reply-To: <336363.patch.9a09ad4ceb4a@nixpkgs.nixlore.dev>
References: <336363@nixpkgs.nixlore.dev> <336363.patch.9a09ad4ceb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336363#discussion_r1725533461
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "byedpi";
> +  version = "0.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "hufrea";
> +    repo = "byedpi";
> +    rev = "refs/tags/v${finalAttrs.version}";

I believe that you can shorten this to just `"v${finalAttrs.version}"`, i.e. no need for `refs/tags/`.
