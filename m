From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adr-tools: init
Date: Tue, 27 Feb 2024 16:36:34 +0000
Message-ID: <287479.rc1504583575@nixpkgs.nixlore.dev>
In-Reply-To: <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev> <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479#discussion_r1504583575
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "adr-tools";
> +  version = "3.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/npryce/${pname}/archive/refs/tags/${version}.tar.gz";
> +    hash = "sha256-lJDzGkV8JTxBEzE+1jUu/L+PkklwowmghIiDO5wyXXw=";
> +  };

You could change this to `fetchFromGithub`, but it does add a bit more complexity. The `buildPhase` is a bunch of checks from upstream, and it expects to have `adr` in it's PATH. You would have to do your own `unpackPhase` like here: https://github.com/NixOS/nixpkgs/blob/5d31883bce72721ece5b3cbee89e2f22e79b240e/pkgs/tools/security/bmrsa/11.nix#L14. I think this is fine, though I would ask for a second opinion.
