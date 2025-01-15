From: "NateEag" <NateEag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Wed, 15 Jan 2025 03:39:59 +0000
Message-ID: <357145.rc1915901073@nixpkgs.nixlore.dev>
In-Reply-To: <357145.rc1904114739@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.rc1904114739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1915901073
X-GitHub-Login: NateEag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    # hformat fails if HOME is not set.
> +    export HOME=.
> +    dd if=/dev/zero of=disk.hfs bs=1k count=800
> +    ls -lha .

oops, good catch - thanks!
