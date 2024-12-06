From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lima: 1.0.1 -> 1.0.2 and add version test
Date: Fri, 06 Dec 2024 14:45:18 +0000
Message-ID: <361378.rc1873452807@nixpkgs.nixlore.dev>
In-Reply-To: <361378.rc1872510294@nixpkgs.nixlore.dev>
References: <361378@nixpkgs.nixlore.dev> <361378.rc1872510294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361378#discussion_r1873452807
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

How about this direction? https://github.com/NixOS/nixpkgs/pull/361378/commits/f28ecbe89ad9011c0ab45a42a6ed361db2f084e9

At least, age and several packages using these test.

https://github.com/NixOS/nixpkgs/blob/b59eb3364e8ced9912a076a26205ef870ebdbd02/pkgs/by-name/ag/age/package.nix#L27-L34
