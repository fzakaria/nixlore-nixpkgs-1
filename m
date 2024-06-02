From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Sun, 02 Jun 2024 21:58:46 +0000
Message-ID: <316730.rc1623659434@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1623654913@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1623654913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1623659434
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ];
> +
> +    nativeBuildInputs = with pkgs; [
> +      gawk
> +      help2man
> +    ];
> +
> +    OPENSSL_DIR = lib.attrsets.getOutput "dev" pkgs.openssl;

Thanks, that is indeed much more straight forward :+1: 

For some reason it did not work like that in my first attempt at packaging in the original repo using [crane](https://github.com/ipetkov/crane); which, in hindsight, might have been overkill.
