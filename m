From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Sun, 16 Mar 2025 07:16:07 +0000
Message-ID: <389678.rc1997507147@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1997507147
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    substituteInPlace config/packages/sowing.py \
> +      --replace-fail "bfort = os.path.join(archdir,'bin','bfort')" \
> +      "bfort = '${sowing}/bin/bfort'"
> +  '';
> +
> +  preConfigure = ''
> +    export SLEPC_DIR=$PWD
> +  '';

Could you explain this please in a comment?
