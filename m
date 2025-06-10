From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: add runtime dependency on libmsquic
Date: Tue, 10 Jun 2025 14:07:23 +0000
Message-ID: <415555.rc2138010626@nixpkgs.nixlore.dev>
In-Reply-To: <415555.rc2137929107@nixpkgs.nixlore.dev>
References: <415555@nixpkgs.nixlore.dev> <415555.rc2137929107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415555#discussion_r2138010626
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -36,6 +37,10 @@ buildDotnetModule rec {
> [...]
>  
> +  runtimeDeps = [
> +    libmsquic
> +  ];
> +
>    passthru.tests = {
>      inherit (nixosTests) technitium-dns-server;
>    };

Agreed.  Unfortunately the nixos module has no options for configuring the service, so we'd probably have to do it all imperatively via the api (https://github.com/TechnitiumSoftware/DnsServer/blob/master/APIDOCS.md)
