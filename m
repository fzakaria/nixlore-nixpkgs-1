From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepass: init at 1.6.2
Date: Tue, 12 Mar 2024 20:34:00 +0000
Message-ID: <295227.rc1522077737@nixpkgs.nixlore.dev>
In-Reply-To: <295227.patch.fe8dc5d45a0d@nixpkgs.nixlore.dev>
References: <295227@nixpkgs.nixlore.dev> <295227.patch.fe8dc5d45a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295227#discussion_r1522077737
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +buildGoModule rec{
> +  pname = "bepass";
> +  version = "1.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "bepass-org";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
