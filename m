From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitter: match about page's version string with upstream
Date: Sun, 29 Jun 2025 04:32:02 +0000
Message-ID: <420879.rc2173594203@nixpkgs.nixlore.dev>
In-Reply-To: <420879.patch.56629ead4ce9@nixpkgs.nixlore.dev>
References: <420879@nixpkgs.nixlore.dev> <420879.patch.56629ead4ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420879#discussion_r2173594203
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
> @@ -6,53 +6,52 @@
> [...]
> +    hash = "sha256-YOwoN3sC5g9oV1gbIu2TQE4SCAoNDONvEQy9xvzKD/c=";
> +  };
> +
> +  lockFile = ./lock.json;
> +
> +  patches = [
> +    (replaceVars ./nitter-version.patch {
> +      version = lib.replaceString "-" "." date;

```suggestion
      version = lib.pipe finalAttrs.version [ lib.splitVersion (lib.takeEnd 3) (lib.concatStringsSep ".") ];
```
