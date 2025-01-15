From: "NateEag" <NateEag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Wed, 15 Jan 2025 03:37:53 +0000
Message-ID: <357145.rc1915900055@nixpkgs.nixlore.dev>
In-Reply-To: <357145.rc1904114560@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.rc1904114560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1915900055
X-GitHub-Login: NateEag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchTarball {
> +    url = "https://ftp.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-3.2.6.tar.gz";
> +    sha256 = "1pv3sw8jhsd1k2bkyy2r3b3mhiijwaa7jyvmaiw50s7dja2wa9qv";
> +  };
> +
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/man/man1"

Any particular reason for dropping the double quotes, @SuperSandro2000 ?

I'm guessing the `$out` dir is guaranteed not to have spaces in the path, but it feels a little weird to me - `shellcheck` would whine about the risk of accidental word splitting.
