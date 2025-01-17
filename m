From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Fri, 17 Jan 2025 20:34:28 +0000
Message-ID: <369346.rc1920709563@nixpkgs.nixlore.dev>
In-Reply-To: <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1920709563
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/tantivy-go/default.nix b/pkgs/by-name/an/anytype/tantivy-go/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "tantivy-go";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "anyproto";
> +    repo = pname;

Do not specify repo name by the package name

It is considered an antipattern, AFAIK.
```suggestion
    repo = "tantivy-go";
```
