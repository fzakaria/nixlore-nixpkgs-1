From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.3.43 -> 6.3.44
Date: Sat, 25 Nov 2023 18:47:30 +0000
Message-ID: <269842.rc1405199701@nixpkgs.nixlore.dev>
In-Reply-To: <269842.patch.b6877b6051d8@nixpkgs.nixlore.dev>
References: <269842@nixpkgs.nixlore.dev> <269842.patch.b6877b6051d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269842#discussion_r1405199701
X-GitHub-Login: bjornfor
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

9 lines of unrelated refactoring.
