From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Tue, 19 Mar 2024 17:25:44 +0000
Message-ID: <295432.rc1530799453@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1946908591@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1946908591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1530799453
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/dita --version
> +    runHook postInstallCheck
> +  '';

Perhaps replace this [with `passthru.tests.version`](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion), as it’s [preferred](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests).
