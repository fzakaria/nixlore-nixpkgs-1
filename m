From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdpls: init at unstable-2025-08-06
Date: Tue, 05 Aug 2025 12:45:30 +0000
Message-ID: <374108.rc2254237565@nixpkgs.nixlore.dev>
In-Reply-To: <374108.patch.54ca818f5870@nixpkgs.nixlore.dev>
References: <374108@nixpkgs.nixlore.dev> <374108.patch.54ca818f5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374108#discussion_r2254237565
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdpls/package.nix b/pkgs/by-name/md/mdpls/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  meta = {
> +    description = "Markdown preview language server";
> +    homepage = "https://github.com/euclio/mdpls";
> +    license = lib.licenses.unfree; # https://github.com/euclio/mdpls/issues/4

>Creator of this program hasn't set it's license so I'll set it to as "unfree".

Just now, upstream clarified the license in https://github.com/euclio/mdpls/commit/329a63d045497a7af3371eefd828424a67ca5d61

```suggestion
    license = with lib.licenses; [
      mit # or
      asl20
    ];
```
