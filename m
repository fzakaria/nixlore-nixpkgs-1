From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.52.1 -> 2.53.2, terragrunt: 0.75.10 -> 0.76.1
Date: Sat, 15 Mar 2025 20:55:19 +0000
Message-ID: <389836.rc1997322867@nixpkgs.nixlore.dev>
In-Reply-To: <389836.rc1997247830@nixpkgs.nixlore.dev>
References: <389836@nixpkgs.nixlore.dev> <389836.rc1997247830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389836#discussion_r1997322867
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
> @@ -1,69 +1,89 @@
> [...]
> -
> -      touch $out
> -    '';
> +    generateMock =
> +      runCommand "${pname}-test"
> +        {
> +          nativeBuildInputs = [ go-mockery ];
> +          buildInputs = [ go_1_24 ];

Looks like the default go is now 1.24, so not sure this is needed anymore.
