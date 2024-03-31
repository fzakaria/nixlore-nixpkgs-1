From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xivlauncher-rb: init at 1.0.8.2
Date: Sun, 31 Mar 2024 02:21:18 +0000
Message-ID: <300317.rc1545525975@nixpkgs.nixlore.dev>
In-Reply-To: <300317.patch.0798bc54fa3c@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev> <300317.patch.0798bc54fa3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317#discussion_r1545525975
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
> @@ -1,19 +1,35 @@
> [...]
> +  };
> +
> +  source = if useRbPatchedLauncher then rankynbass else goatcorp;
>  in
>    buildDotnetModule rec {
> -    pname = "XIVLauncher";
> -    version = rev;
> +    pname = "XIVLauncher${lib.optionalString useRbPatchedLauncher "-RB"}";

let's not add additional uppercase letters to `pname`

```suggestion
    pname = "XIVLauncher${lib.optionalString useRbPatchedLauncher "-rb"}";
```

https://github.com/NixOS/nixpkgs/blob/37bcb7c95c7a82b298163e63318d71740830588e/pkgs/README.md?plain=1#L351
