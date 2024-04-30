From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Tue, 30 Apr 2024 21:08:52 +0000
Message-ID: <307520.rc1585528048@nixpkgs.nixlore.dev>
In-Reply-To: <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1585528048
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    done
> +    set -e
> +  '';
> +
> +  preConfigure = ''
> +    patchShebangs scripts
> +    ./bootstrap.sh
> +  '';

💡 Personally I'd move the `preConfigure` phase above the `postInstall` phase, so that the order in which the phases are run is also represented in the package…
