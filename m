From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: init at 0.26.54
Date: Wed, 20 Mar 2024 06:40:24 +0000
Message-ID: <285440.rc1531565039@nixpkgs.nixlore.dev>
In-Reply-To: <285440.patch.1f6ad19df490@nixpkgs.nixlore.dev>
References: <285440@nixpkgs.nixlore.dev> <285440.patch.1f6ad19df490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285440#discussion_r1531565039
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +buildDotnetModule rec {
> +  pname = "bicep";
> +  version = "0.26.54";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
