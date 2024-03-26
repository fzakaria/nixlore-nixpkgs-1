From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartib: 1.0.1 -> 1.1.0
Date: Tue, 26 Mar 2024 23:27:33 +0000
Message-ID: <299200.rc1540231363@nixpkgs.nixlore.dev>
In-Reply-To: <299200.patch.f18c020f0b93@nixpkgs.nixlore.dev>
References: <299200@nixpkgs.nixlore.dev> <299200.patch.f18c020f0b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299200#discussion_r1540231363
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bartib/default.nix b/pkgs/tools/misc/bartib/default.nix
> @@ -2,16 +2,19 @@
> [...]
> +    sha256 = "sha256-eVLacxKD8seD8mxVN1D3HhKZkIDXsEsSisZnFbmhpSk=";
>    };
>  
> -  cargoSha256 = "sha256-1ZFwX7NKIainer7o9dIMxwyycdGW8K9euLHad/tF95w=";
> +  cargoSha256 = "sha256-MVQk055u1Ezs3h7rBe6qSia+K+5+TPiYPHdzZ+53fdM=";
> +  cargoPatches = [
> +    ./update_lock-version.patch
> +  ];

I think you can use the following instead:
```nix
  # Cargo.lock is outdated
  preConfigure = ''
    cargo metadata --offline
  '';
```
