From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gate: init at 0.36.7
Date: Sun, 05 May 2024 12:49:49 +0000
Message-ID: <309073.rc1590307089@nixpkgs.nixlore.dev>
In-Reply-To: <309073.patch.615655491933@nixpkgs.nixlore.dev>
References: <309073@nixpkgs.nixlore.dev> <309073.patch.615655491933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309073#discussion_r1590307089
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "gate";
> +    rev = "v${version}";
> +    hash = "sha256-WHxpx20O/HuCWqbY4zTxcjyIhW3+FQtTz5sUGAda71g=";
> +  };
> +
> +  vendorHash = "sha256-dswNJQWqN+u/mnpbj9se2j9uEi0ewNTXVlN3WnNbcyg=";
> +
> +  ldflags = [ "-s" "-w" ];

Go programs sometimes need an internal `version` set so that commands that display it work correctly. For example `"-X main.version=v${version}"` may be needed for a package. 

I haven't looked into gate yet, but could you check if there is anything similar that we can set?
