From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.52.1 -> 2.53.2, terragrunt: 0.75.10 -> 0.76.1
Date: Mon, 17 Mar 2025 14:11:33 +0000
Message-ID: <389836.rc1998825737@nixpkgs.nixlore.dev>
In-Reply-To: <389836.rc1997247830@nixpkgs.nixlore.dev>
References: <389836@nixpkgs.nixlore.dev> <389836.rc1997247830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389836#discussion_r1998825737
X-GitHub-Login: 06kellyjac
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

Yes, the other PR is mentioned at the top. #386264

Considering we want to keep this updated to @latest go even if upstream is on 1_24 already I'd say it's worth keeping. Also it means we could merge as-is if this is the only holdup
