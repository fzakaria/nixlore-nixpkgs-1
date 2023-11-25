From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.3.43 -> 6.3.44
Date: Sat, 25 Nov 2023 19:22:33 +0000
Message-ID: <269842.rc1405207834@nixpkgs.nixlore.dev>
In-Reply-To: <269842.rc1405199701@nixpkgs.nixlore.dev>
References: <269842@nixpkgs.nixlore.dev> <269842.rc1405199701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269842#discussion_r1405207834
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -15,17 +15,22 @@ let
> [...]
> -  buildInputs = [ (python3.withPackages (ps: [ ps.requests ])) ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    (python3.withPackages (ps: [ ps.requests ]))
> +  ];

Is this an issue? I often get encouraged to do this kind of refactoring as part of a package update ( e.g. https://github.com/NixOS/nixpkgs/pull/266533#discussion_r1398411940 ).
