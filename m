From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versatiles: init at 0.12.10
Date: Sun, 27 Oct 2024 06:02:26 +0000
Message-ID: <350343.rc1817989051@nixpkgs.nixlore.dev>
In-Reply-To: <350343.rc1817947563@nixpkgs.nixlore.dev>
References: <350343@nixpkgs.nixlore.dev> <350343.rc1817947563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350343#discussion_r1817989051
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "versatiles";
> +  version = "0.12.9"; # When updating: Replace with current version
> +
> +  src = fetchFromGitHub {
> +    owner = "versatiles-org";
> +    repo = "versatiles-rs";
> +    rev = "a1896bc1e639ec46bd00f89bffaba9181614515a"; # When updating: Replace with long commit hash of new version

Better
```suggestion
    rev = "refs/tags/v${version}";
```
