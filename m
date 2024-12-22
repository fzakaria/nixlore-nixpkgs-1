From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sun, 22 Dec 2024 12:42:44 +0000
Message-ID: <367042.rc1894918858@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894641928@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894641928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894918858
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +in
> +
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "Dark-Alex-17";
> +    repo = "managarr";
> +    rev = "v${version}";

Thanks for the input; for the moment, I've left it at nix-update-script in order not to change too much, and the only example of a Rust package using autoupdate I could find quickly was kanidm, which uses it to specify some options. I assume the bot runs update scripts on all packages automatically anyways so stating this here isn't strictly necessary.

Also it's a bit opaque to me how the hashes are updated, I can run the update scripts, but it will only update the versions here, but hashes remain unchanged, so there needs to be something happening in the background that isn't explained where I have looked at yet.
