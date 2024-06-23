From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmesh: init at 11.0.0
Date: Sun, 23 Jun 2024 04:27:29 +0000
Message-ID: <321893.rc1649896427@nixpkgs.nixlore.dev>
In-Reply-To: <321893.r2134063137@nixpkgs.nixlore.dev>
References: <321893@nixpkgs.nixlore.dev> <321893.r2134063137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321893#discussion_r1649896427
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmesh/default.nix b/pkgs/development/libraries/openmesh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +let
> +  version = "11.0.0";
> +  versionParts = builtins.splitVersion version;
> +  majorVersion = builtins.elemAt versionParts 0;
> +  minorVersion = builtins.elemAt versionParts 1;
> +  majorMinorVersion = "${majorVersion}.${minorVersion}";

You can use the functions under `lib.versions` to do this.
