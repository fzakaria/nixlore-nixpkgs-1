From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: init at 0.3.3
Date: Sun, 04 Aug 2024 23:36:20 +0000
Message-ID: <332340.rc1703417155@nixpkgs.nixlore.dev>
In-Reply-To: <332340.patch.27e83d216998@nixpkgs.nixlore.dev>
References: <332340@nixpkgs.nixlore.dev> <332340.patch.27e83d216998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332340#discussion_r1703417155
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "microfetch";
> +  version = "0.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "NotAShelf";
> +    repo = "microfetch";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

I'm not a huge fan of `rec` but this'll do.
