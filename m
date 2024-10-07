From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Mon, 07 Oct 2024 09:24:27 +0000
Message-ID: <337736.rc1789854546@nixpkgs.nixlore.dev>
In-Reply-To: <337736.rc1787675477@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.rc1787675477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1789854546
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -2,29 +2,42 @@
> [...]
> +  writeShellScript,
>  }:
>  let
> +  pname = "sysdig-cli-scanner";
>    versionMetadata = import ./sysdig-cli-scanner.versions.nix;
>    fetchForSystem = versionMetadata.${stdenv.system} or (throw "unsupported system ${stdenv.system}");
> +
> +  wrapper = writeShellScript "${pname}" ''

I don't know if the name of the wrapper derivation is really that important, since it's not going to be exposed as a package.
For the record, I was following the same constructs as this package: 

https://github.com/NixOS/nixpkgs/blob/e74612b0448ba9a726bbc1e98a99be6224ba4565/pkgs/games/fallout-ce/build.nix
