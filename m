From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Thu, 27 Mar 2025 08:56:42 +0000
Message-ID: <341239.rc2015992635@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r2015992635
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tacent";
> +  version = "0.8.18";
> +
> +  src = fetchFromGitHub {
> +    owner = "bluescan";
> +    repo = "tacent";
> +    tag = finalAttrs.version;

This should be:
```nix
tag = "v${finalAttrs.version}";
```
Currently this very much has failing builds all over hydra because of this.
