From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sun, 12 Jan 2025 19:53:51 +0000
Message-ID: <370955.rc1912525032@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1912525032
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs --build make_dungeon.py
> +
> +    # Fix the lack of the = symbol in the cli of cppcheck
> +    substituteInPlace Makefile --replace-fail "--template " "--template="
> +
> +    # Replace /bin/echo with the actual path in the nix store

```suggestion
```
I'm a fan of [superfluous comments](https://github.com/NixOS/nixpkgs/pull/331867#discussion_r1704685492) myself, but this is a pretty well-known pattern in Nixpkgs, and doesn't really need to be there. If you feel strongly about it, feel free to leave it here; this isn't a blocking comment.
