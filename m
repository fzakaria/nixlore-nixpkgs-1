From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klayout segfault
Date: Mon, 23 Sep 2024 13:06:53 +0000
Message-ID: <343946.c2368171970@nixpkgs.nixlore.dev>
In-Reply-To: <343946@nixpkgs.nixlore.dev>
References: <343946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343946#issuecomment-2368171970
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce (warning, very big trace):

`nix-shell -p nix-info --run "nix-info -m"
`
>  - system: `"x86_64-linux"`
>  - host os: `Linux 6.6.36.3-microsoft-standard-WSL2+, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
>  - multi-user?: `no`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.18.5`
>  - nixpkgs: `/home/roland/.nix-defexpr/channels/nixpkgs`


`nix run nixpkgs#klayout
`
> -e:1: [BUG] Segmentation fault at 0x0000000000000010
> ruby 3.3.4 (2024-07-09 revision be1089c8ec) [x86_64-linux]
> ...
