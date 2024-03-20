From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tproxy: init at 0.8.1
Date: Wed, 20 Mar 2024 22:15:32 +0000
Message-ID: <297045.rc1532953039@nixpkgs.nixlore.dev>
In-Reply-To: <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
References: <297045@nixpkgs.nixlore.dev> <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297045#discussion_r1532953039
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tproxy/package.nix b/pkgs/by-name/tp/tproxy/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildGoModule rec {
> +  pname = "tproxy";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kevwan";
> +    repo = "tproxy";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

Helps to avoid branch/tag confusion.
