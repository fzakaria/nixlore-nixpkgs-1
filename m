From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Mon, 13 Nov 2023 15:17:25 +0000
Message-ID: <266900.rc1391257731@nixpkgs.nixlore.dev>
In-Reply-To: <266900.rc1390480550@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.rc1390480550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1391257731
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +nimPackages.buildNimPackage rec {
> +  pname = "emocli";
> +  version = "1.0.0";
> +  src = fetchFromGitLab {
> +    owner = "AsbjornOlling";
> +    repo = "emocli";
> +    rev = "v${version}";

Ah good catch! Not great that I missed such a big thing.
Strangely it seemed to still build using `nix-build -A emocli` from the root dir of my nixpks fork.
I might just be misunderstanding how nix caching works...

I fixed it by renaming the tag on the source repository. It should have been with a prefixed "v" for consistency anyway.
Thanks!
