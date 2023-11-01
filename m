From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:25:30 +0000
Message-ID: <264552.rc1378356098@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.13203a721647@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.13203a721647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378356098
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "watchdogd";
> +  version = "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "troglobit";
> +    repo = "watchdogd";
> +    rev = "${version}";

Unnecessary string interpolation

```suggestion
    rev = version;
```
