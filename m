From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 23:01:12 +0000
Message-ID: <264552.rc1441068210@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1441017758@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1441017758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441068210
X-GitHub-Login: vifino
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

finalAttrs helps while overriding as it'll update when you override the version, but I think it's not worth it here, since the only relevant place is in the fetcher, where the hash will change.
