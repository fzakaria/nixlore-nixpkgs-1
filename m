From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga: init at 1.5.3
Date: Fri, 10 May 2024 08:54:06 +0000
Message-ID: <310534.rc1596478690@nixpkgs.nixlore.dev>
In-Reply-To: <310534.patch.6134b783cbcd@nixpkgs.nixlore.dev>
References: <310534@nixpkgs.nixlore.dev> <310534.patch.6134b783cbcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310534#discussion_r1596478690
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +in
> +
> +buildGoModule {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
