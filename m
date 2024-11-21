From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Thu, 21 Nov 2024 21:51:21 +0000
Message-ID: <356831.rc1852957148@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1848923759@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1848923759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1852957148
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/fetcher.nix b/pkgs/applications/science/math/matlab/fetcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "matlab-download";
> +  inherit version;
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    # As mpm is bubblewrapped, it cannot write to $out directly
> +    ${mpm}/bin/mpm download --release ${version} --platforms glnxa64 --destination matlab --products ${lib.escapeShellArgs products}

mpm can't write to $out as it is bubblewrapped and /nix/store is mounted read-only (https://github.com/NixOS/nixpkgs/issues/239017). It needs to be bubblewrapped as the original downloaded executable unpacks another executable and then runs that.
