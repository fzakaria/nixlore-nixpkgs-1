From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Wed, 01 Jan 2025 12:48:02 +0000
Message-ID: <369386.rc1900391592@nixpkgs.nixlore.dev>
In-Reply-To: <369386.rc1899658421@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.rc1899658421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1900391592
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "utzig";
> +    repo = "lm4tools";
> +    rev = "v${version}";
> +    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
> +  };
> +  sourceRoot = "${src.name}/lm4flash";

After thinking about it, I think it's still better to package both, even if you won't use it, because if someone else wants to they might help figuring out why it's not working.

If you still don't want to do it, then I can accept that.

Though if you do it, don't forget to also update the meta.description and pname!
meta.mainProgram can stay, since that is the most useful of the two.
