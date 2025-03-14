From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.openssh: Added SFTP testcase
Date: Fri, 14 Mar 2025 14:22:48 +0000
Message-ID: <389118.rc1995676673@nixpkgs.nixlore.dev>
In-Reply-To: <389118.rc1994674661@nixpkgs.nixlore.dev>
References: <389118@nixpkgs.nixlore.dev> <389118.rc1994674661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389118#discussion_r1995676673
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -152,6 +152,36 @@ in {
> [...]
>  
> +    server-sftp =
> +      { pkgs, ... }:
> +      {
> +        environment.etc."ssh/authorized_keys/alice" = {
> +          mode = "0644";
> +          text = snakeOilPublicKey;
> +        };

I assumed this was necessary with the `ChrootDirectory` - but seems to work without. Adjusted.
