From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lima: 1.0.1 -> 1.0.2 and add version test
Date: Fri, 06 Dec 2024 06:33:13 +0000
Message-ID: <361378.rc1872670776@nixpkgs.nixlore.dev>
In-Reply-To: <361378.rc1872510294@nixpkgs.nixlore.dev>
References: <361378@nixpkgs.nixlore.dev> <361378.rc1872510294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361378#discussion_r1872670776
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -48,27 +53,33 @@ buildGoModule rec {
> [...]
>    doInstallCheck = true;
>    installCheckPhase = ''
>      USER=nix $out/bin/limactl validate templates/default.yaml
>    '';
> 
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    tests.version = testers.testVersion { package = lima; };

Thank you for reviewing! I had learned versionCheckHook yesterday at https://github.com/NixOS/nixpkgs/pull/358956#discussion_r1871002548.

However, versionCheckHook ignores environment variables even if they are defined in `preVersionCheck`. So, I don't know how to resolve the [`panic: $HOME is not defined`](https://github.com/lima-vm/lima/blob/v1.0.2/pkg/limayaml/defaults.go#L52) in this package...

I've tried creating special test code with writeShellApplication, but I don't know how to inject lima's `placeholder "out"` in that. 🙇‍♂️
