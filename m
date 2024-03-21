From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Thu, 21 Mar 2024 07:27:30 +0000
Message-ID: <295432.rc1533354656@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1950947910@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1950947910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1533354656
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "dita --version";
> +    version = "${finalAttrs.version}";

You can omit these if you like, [defaults](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/testers/default.nix#L60-L61) should work in this case.
