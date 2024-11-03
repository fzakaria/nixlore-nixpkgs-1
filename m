From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Sun, 03 Nov 2024 10:19:26 +0000
Message-ID: <349654.rc1826948084@nixpkgs.nixlore.dev>
In-Reply-To: <349654.patch.613babf6a65d@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.patch.613babf6a65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1826948084
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildGoModule rec {
> +  pname = "copywrite";
> +  version = "0.19.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = "copywrite";
> +    rev = "6ed520a710166c6094098b786c63f212604654a4"; # matches tag release

```suggestion
    rev = "v${version}";
```

You can checkout a tagged revision like this, no need to fiddle with the hashes.
