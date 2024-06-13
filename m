From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Thu, 13 Jun 2024 01:48:30 +0000
Message-ID: <316901.rc1637369384@nixpkgs.nixlore.dev>
In-Reply-To: <316901.patch.306018c0405d@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.patch.306018c0405d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1637369384
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Freed-Wu";
> +    repo = "autotools-language-server";
> +    rev = version;
> +    hash = "sha256-V0EOV1ZmeC+4svc2fqV6AIiL37dkrxUJAnjywMZcENw=";
> +  };
> +  patches = [

Each patch in nixpkgs applied to the upstream source should be documented, please explain the purpose of the patch.

For example,
```
  patches = [
    # Allow building with bison 3.7
    # PR at https://github.com/GoldenCheetah/GoldenCheetah/pull/3590
    (fetchpatch {
      url = "https://github.com/GoldenCheetah/GoldenCheetah/commit/e1f42f8b3340eb4695ad73be764332e75b7bce90.patch";
      sha256 = "1h0y9vfji5jngqcpzxna5nnawxs77i1lrj44w8a72j0ah0sznivb";
    })
  ];
```
