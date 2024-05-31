From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Fri, 31 May 2024 20:43:36 +0000
Message-ID: <316248.rc1622934333@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1622934333
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +}:
> +let
> +  pname = "open-webui";
> +  version = "0.1.124";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
