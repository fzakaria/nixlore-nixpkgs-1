From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Tue, 06 Aug 2024 12:31:01 +0000
Message-ID: <329102.rc1705452272@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1705384322@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1705384322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1705452272
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "KarypisLab";
> +    repo = "ParMETIS";
> +    rev = "d90a2a6cf08d1d35422e060daa28718376213659";
> +    hash = "sha256-22YQxwC0phdMLX660wokRgmAif/9tRbUmQWwNMZ//7M=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  enableParallelBuilding = true;

Are you sure?
If i remove the line it seems like the build takes more time:

```
# command used: `time nix-build . -A parmetis`
# with `enableParallelBuilding = true;`
nix-build . -A parmetis  1.68s user 0.34s system 8% cpu 22.698 total
# vs without `enableParallelBuilding = true;`
nix-build . -A parmetis  1.67s user 0.35s system 3% cpu 57.441 total
```
