From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 14:17:25 +0000
Message-ID: <375328.rc1975489291@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975246741@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975246741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975489291
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitea {
> +    fetchSubmodules = true;
> +    domain = "codeberg.org";
> +    owner = "xrsh";
> +    repo = "xrsh";
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "435ac2fc51d5966a86607bb5ede3661a210157d4";
> +    hash = "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=";

It would probably be better to not rely on fetchers directly for this exact reason. You'd also want to build the package anyways to make sure it works, so setting the hash to an empty string makes sense.

That said, adding an update script would probably be even better:

```
  passthru.updateScript = unstableGitUpdater { };
```

With this, you just can use [nix-update](https://search.nixos.org/packages?channel=unstable&show=nix-update&from=0&size=50&sort=relevance&type=packages&query=nix-update) and it will take care of updating the source and hash for you:

```
nix-update -u xrsh
```

```diff
-    rev = "435ac2fc51d5966a86607bb5ede3661a210157d4";
-    hash = "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=";
+    rev = "5d6e9f4615e57f01ba0859000d90f4f162a06653";
+    hash = "sha256-9I6c1GkO7XQZ242ZBCxPiPxkZaYYi/UDLoUvS6nE+M0=";
```

This also makes it possible for the [update bot](https://github.com/r-ryantm) to automatically check if new versions exist, open a PR for them and ping maintainers for review.
