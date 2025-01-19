From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Sun, 19 Jan 2025 20:05:46 +0000
Message-ID: <373754.rc1921623674@nixpkgs.nixlore.dev>
In-Reply-To: <373754.rc1915402917@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev> <373754.rc1915402917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#discussion_r1921623674
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "stalwart-cli";
> +  version = "0.11.1";
> +
> +  src = fetchFromGitHub {

Yes, but is this really a solid solution?
I mean look at my current PR. The CLI doesn't need anything special, which in turn means I would have to exclude almost everything from the server package using the boolean value. 

In my opinion it feels odd.
I currently prefer the solution of @xanderio using the stalwart-mail source but have it as an own package.
