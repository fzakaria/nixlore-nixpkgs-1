From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 22:17:16 +0000
Message-ID: <264552.rc1441017758@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.13203a721647@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.13203a721647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441017758
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "watchdogd";
> +  version = "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "troglobit";
> +    repo = "watchdogd";
> +    rev = version;

nit: consider using the finalAttrs pattern. It's supposed to be better in some ways, but I'm not sure about the specifics.

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "watchdogd";
  version = "3.5";

  src = fetchFromGitHub {
    owner = "troglobit";
    repo = "watchdogd";
    rev = finalAttrs.version;
```
