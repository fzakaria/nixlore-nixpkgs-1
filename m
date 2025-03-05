From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.shfmt: init
Date: Wed, 05 Mar 2025 12:11:05 +0000
Message-ID: <385939.rc1981285201@nixpkgs.nixlore.dev>
In-Reply-To: <385939.patch.6f52f21ad2ca@nixpkgs.nixlore.dev>
References: <385939@nixpkgs.nixlore.dev> <385939.patch.6f52f21ad2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385939#discussion_r1981285201
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/shfmt/default.nix b/pkgs/build-support/testers/shfmt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name,
> +  src,
> +  indent ? 2,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  inherit name src indent;

Why not this:

```suggestion
  inherit src indent;
  name = "shfmt-${name}";
```
