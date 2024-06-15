From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Peigongdsd update kvmtool
Date: Sat, 15 Jun 2024 23:28:32 +0000
Message-ID: <319654.rc1641578440@nixpkgs.nixlore.dev>
In-Reply-To: <319654.patch.9f96a4060f64@nixpkgs.nixlore.dev>
References: <319654@nixpkgs.nixlore.dev> <319654.patch.9f96a4060f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319654#discussion_r1641578440
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -1,12 +1,13 @@
> [...]
> -  src = fetchzip {
> -    url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/snapshot/kvmtool-106e2ea7756d980454d68631b87d5e25ba4e4881.tar.gz";
> -    hash = "sha256-wpc5DfHnui0lBVH4uOq6a7pXVUZStjNLRvauu6QpRvE=";
> +  src = fetchgit {
> +    url = "https://github.com/kvmtool/kvmtool.git";
> +    rev = "da4cfc3e540341b84c4bbad705b5a15865bc1f80";
> +    hash = "sha256-05tNsZauOXe1L1y1YchzvLZm3xOctPJhHCjyAyRnwy4=";
>    };

maybe it would be better to use the github specific fetcher? remember to update the hash and the inputs.

```suggestion
  src = fetchFromGitHub {
    owner = "kvmtool";
    repo = "kvmtool";
    rev = "da4cfc3e540341b84c4bbad705b5a15865bc1f80";
    hash = "sha256-?????";
  };
```
