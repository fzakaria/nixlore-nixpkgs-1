From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonring: init at 0.0.950
Date: Sun, 06 Jul 2025 16:34:41 +0000
Message-ID: <422840.rc2188457478@nixpkgs.nixlore.dev>
In-Reply-To: <422840.rc2188060601@nixpkgs.nixlore.dev>
References: <422840@nixpkgs.nixlore.dev> <422840.rc2188060601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422840#discussion_r2188457478
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonring/package.nix b/pkgs/by-name/mo/moonring/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  version = "0.0.950";
> +
> +  src = requireFile {
> +    name = "moonring-win.zip"; # Windows build is easiest to extract
> +    url = "https://dene.itch.io/moonring#download";
> +    # Use `nix --extra-experimental-features nix-command hash file --sri --type sha256` to get the correct hash
> +    hash = "sha256-DHTgl5wTv0yM416AzUNOsz0iTcRrcSKUg1lPoojQXLA=";
> +  };

The command in the comment will tell you if you have the exact same version of the file:

```
$ nix --extra-experimental-features nix-command hash file --sri --type sha256 moonring-win.zip
sha256-DHTgl5wTv0yM416AzUNOsz0iTcRrcSKUg1lPoojQXLA=
```

so I think this is resolved. Also, because `requireFile` is used here, you will get a message printed out that also shows how to check your file hash, and how to add it to the store.
