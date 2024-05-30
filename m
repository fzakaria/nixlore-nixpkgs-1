From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liboqs: 0.8.0 -> 0.10.0, migrate to by name
Date: Thu, 30 May 2024 11:46:22 +0000
Message-ID: <310224.rc1620553862@nixpkgs.nixlore.dev>
In-Reply-To: <310224.patch.e7694d9b4fab@nixpkgs.nixlore.dev>
References: <310224@nixpkgs.nixlore.dev> <310224.patch.e7694d9b4fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310224#discussion_r1620553862
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboqs/package.nix b/pkgs/by-name/li/liboqs/package.nix
> @@ -4,21 +4,31 @@
> [...]
> +  version = "0.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "open-quantum-safe";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-h3mXoGRYgPg0wKQ1u6uFP7wlEUMQd5uIBt4Hr7vjNtA=";
> +    repo = finalAttrs.pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
