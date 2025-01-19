From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Sun, 19 Jan 2025 07:28:49 +0000
Message-ID: <369346.rc1921489659@nixpkgs.nixlore.dev>
In-Reply-To: <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1921489659
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -1,40 +1,118 @@
> [...]
> -    url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
> -    hash = "sha256-inqJvx5K/k97X50E0FYlzJDKqrVjAU6ZKIVdCWHr8NI=";
> +  version = "0.44.0";
> +  src = fetchFromGitHub {
> +    owner = "anyproto";
> +    repo = "anytype-ts";
> +    rev = "v${version}";
> +    sha256 = "sha256-a2ZnTEAFzzTb+lxtQkC6QLG5SP1+gDSjI9dqUNZWfCg=";

Can we use `tag` and `hash` here since we are using the tag version releases?
```suggestion
    tag = "v${version}";
    hash = "sha256-a2ZnTEAFzzTb+lxtQkC6QLG5SP1+gDSjI9dqUNZWfCg=";
```
