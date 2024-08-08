From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Thu, 08 Aug 2024 13:29:08 +0000
Message-ID: <332501.rc1709506527@nixpkgs.nixlore.dev>
In-Reply-To: <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1709506527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D $src $out/bin/sysdig-cli-scanner
> +
> +    wrapProgram $out/bin/sysdig-cli-scanner \
> +      --add-flags --dbpath="/tmp/sysdig-cli-scanner/"

Do we really want to use a predictable directory for that?
Also people using a tmpfs under /tmp won't benefit from this.
