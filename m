From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Tue, 02 Jul 2024 00:55:04 +0000
Message-ID: <323696.rc1661677210@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1660598676@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1660598676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1661677210
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21553,6 +21553,14 @@ with pkgs;
> [...]
> +  liana = callPackage ../by-name/li/liana {
> +    withGui = true;
> +  };
> +
> +  lianad = callPackage ../by-name/li/liana {
> +    withGui = false;
> +  };
> +

> `lianad = callPackage liana.override { withGui = false; };`

looks like CI [doesn't like this approach](https://github.com/NixOS/nixpkgs/actions/runs/9753108716/job/26917825105?pr=323696#step:7:16):
```
- Attribute `pkgs.lianad` is a new top-level package using `pkgs.callPackage ... { /* ... */ }`.
  Please define it in pkgs/by-name/li/lianad/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.

This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
```
