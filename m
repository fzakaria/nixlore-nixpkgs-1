From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Wed, 26 Mar 2025 23:34:40 +0000
Message-ID: <393448.rc2015131927@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015131927
X-GitHub-Login: GaetanLepage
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

While you are definitely correct @johnrichardrinehart, `tag`-fetching is the default/go-to way of fetching sources from GitHub in `nixpkgs`. While it has the drawback you mention, it allows for bumping versions automatically with the bot.
I genuinely don't know if this kind of choice is subjective enough to fall under the authority of the package maintainer or not. If it does, then do whatever you feel like.

The rationale is that if many maintainers start making things differently from the adopted conventions, for "personal" preferences, then the giant code base that is nixpkgs will get harder to maintain.

As maintainers statistically come and go, following conventions and ensuring the maximum homogeneity in the code has great value.
