From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-util: init at 0.24.1
Date: Sun, 20 Oct 2024 10:43:54 +0000
Message-ID: <349584.rc1807768399@nixpkgs.nixlore.dev>
In-Reply-To: <349584.patch.f170026b65a9@nixpkgs.nixlore.dev>
References: <349584@nixpkgs.nixlore.dev> <349584.patch.f170026b65a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349584#discussion_r1807768399
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hickory-util/package.nix b/pkgs/by-name/hi/hickory-util/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  fetchCrate,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "hickory-util";
> +  version = "0.24.1";
> +
> +  src = fetchCrate {
> +    inherit pname version;

```suggestion
    pname = "hickory-util";
    inherit version;
```
I think `src` `pname`s or `repos` should be static.
