From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 08:34:27 +0000
Message-ID: <393448.rc2015951813@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015951813
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule {
> +  pname = "opkssh";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;

> \<git revision\>:\<source hash> is 1:1,

It is 1:m for m ∈ {0, 1}, since commits can be amended and force-pushed as well, and I don't really see how getting a 404 instead of a hash mismatch in case upstream does git things they are not supposed to do is better.
