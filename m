From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigpio: init at 79
Date: Wed, 01 Jan 2025 14:59:59 +0000
Message-ID: <366003.rc1900414017@nixpkgs.nixlore.dev>
In-Reply-To: <366003.patch.bcbe34f62862@nixpkgs.nixlore.dev>
References: <366003@nixpkgs.nixlore.dev> <366003.patch.bcbe34f62862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366003#discussion_r1900414017
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pigpio";
> +  version = "79";
> +
> +  src = fetchFromGitHub {
> +    owner = "joan2937";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
make sure to use `finalAttrs` pattern:
- #315337
