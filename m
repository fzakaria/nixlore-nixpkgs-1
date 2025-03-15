From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.52.1 -> 2.53.2, terragrunt: 0.75.10 -> 0.76.1
Date: Sat, 15 Mar 2025 19:33:34 +0000
Message-ID: <389836.rc1997247830@nixpkgs.nixlore.dev>
In-Reply-To: <389836.patch.8995a90df4bd@nixpkgs.nixlore.dev>
References: <389836@nixpkgs.nixlore.dev> <389836.patch.8995a90df4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389836#discussion_r1997247830
X-GitHub-Login: cideM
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

I feel like I've seen a commit like this recently before I went on holidays and didn't check GitHub. Not sure what happened to it.

Doesn't this mean that someone needs to remember to convert this back to just `go` at some point? Otherwise this package will forever be stuck on a specific Go version.
