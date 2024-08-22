From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Thu, 22 Aug 2024 12:31:09 +0000
Message-ID: <272939.rc1726966867@nixpkgs.nixlore.dev>
In-Reply-To: <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1726966867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  preCheck = ''
> +    substituteInPlace internal/git/git.go \
> +      --replace '.Command("git"' '.Command("${lib.getExe git}"'
> +
> +    substituteInPlace cmd/pint/tests/* \
> +      --replace 'curl ' '${lib.getExe curl} ' \
> +      --replace 'perl' '${lib.getExe perl}' \
> +      --replace 'exec git' 'exec ${lib.getExe git}'

This must be --replace-fail
