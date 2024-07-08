From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Mon, 08 Jul 2024 18:11:33 +0000
Message-ID: <304721.rc1669072515@nixpkgs.nixlore.dev>
In-Reply-To: <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1669072515
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +resholve.mkDerivation rec {
> +  pname = "lldap-cli";
> +  version = "0-unstable-2024-05-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "ibizaman";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
