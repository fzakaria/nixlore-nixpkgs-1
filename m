From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 09:55:21 +0000
Message-ID: <269247.rc1432497600@nixpkgs.nixlore.dev>
In-Reply-To: <269247.rc1432051135@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.rc1432051135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432497600
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srm-cuarzo/package.nix b/pkgs/by-name/sr/srm-cuarzo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (self: {
> +  pname = "srm-cuarzo";
> +  version = "0.4.0-1";
> +  rev = "v${self.version}";
> +  hash = "sha256-PWtDSBYw62sfyN2lpd7NY8SbqDrt5IN1rdLZRtDfals=";
> +
> +  src = fetchFromGitHub {
> +    inherit (self) rev hash;

It's something I do often enough (with other packages) for it to bug me that it takes this much noise to do. These two attrs is something that takes almost no effort to add and none to maintain but removes a lot of friction for what I would estimate to be one of the most common overrides for a package, which is changing the version (putting rev there is kind of for completeness's sake since that and hash belong together more than version and hash). And it doesn't take anything away because you can still override src altogether.

> We usually don't do this

Be the change you wish to see etc etc :^) There's a couple examples of at least having `rev` in a let..in block at the top of the file, though. Which is probably pre-recursive mkDerivation, but still.

FWIW I just tried something though, it looks like you can do this:

`overrideAttrs (self: { src = self.src.override { rev = "..."; hash = "..."; }; })`

I still don't really like it, but it's better than having to restate the whole fetchFromGitHub function with args.
