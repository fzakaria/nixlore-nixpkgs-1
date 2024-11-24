From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lan-mouse:_0.9.1_=E2=86=92_0.10.0?=
Date: Sun, 24 Nov 2024 21:21:08 +0000
Message-ID: <358745.rc1855540446@nixpkgs.nixlore.dev>
In-Reply-To: <358745.patch.2fe2ad56a458@nixpkgs.nixlore.dev>
References: <358745@nixpkgs.nixlore.dev> <358745.patch.2fe2ad56a458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358745#discussion_r1855540446
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -1,30 +1,37 @@
> [...]
>      owner = "feschber";
>      repo = "lan-mouse";
>      rev = "v${version}";
> -    hash = "sha256-BadpYZnZJcifhe916/X+OGvTQ4FQeTLnoy0gP/i5cLA=";
> +    hash = "sha256-ofiNgJbmf35pfRvZB3ZmMkCJuM7yYgNL+Dd5mZZqyNk=";
> +  };
> +
> +  prePatch = ''

In case, someone applies a patch using an override/overlay that affects `build.rs`, we should only delete the file after patches have applied.

```suggestion
  postPatch = ''
```

Edit: could you also add a comment as to why this file is being deleted? That would make it easier for future reference, instead of making people dig for PRs/issues
