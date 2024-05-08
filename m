From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 17:50:10 +0000
Message-ID: <310138.rc1594417818@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1594234927@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1594234927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594417818
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p $out/bin $out/share $out/opt
> +    cp -Tr usr/share $out/share
> +    cp -Tr opt $out/opt
> +
> +    makeWrapper $out/opt/ultraleap-hand-tracking-control-panel/ultraleap-hand-tracking-control-panel $out/bin/ultraleap-hand-tracking-control-panel
> +
> +    runHook postInstall
> +  '';

`extraInstallCommands` doesn't seem to be a thing for `stdenv`. I think it's specific to fhsenv wrappers.
