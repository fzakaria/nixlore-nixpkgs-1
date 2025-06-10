From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: add runtime dependency on libmsquic
Date: Tue, 10 Jun 2025 13:36:45 +0000
Message-ID: <415555.rc2137929107@nixpkgs.nixlore.dev>
In-Reply-To: <415555.patch.42c1b3fc63fc@nixpkgs.nixlore.dev>
References: <415555@nixpkgs.nixlore.dev> <415555.patch.42c1b3fc63fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415555#discussion_r2137929107
X-GitHub-Login: nicoonoclaste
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

Ideally, this would be a good time to add a test for DNS-over-QUIC, which would ensure similar issues do not reoccur
