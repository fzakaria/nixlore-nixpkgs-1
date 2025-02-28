From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Fri, 28 Feb 2025 20:11:28 +0000
Message-ID: <383162.rc1975960077@nixpkgs.nixlore.dev>
In-Reply-To: <383162.patch.b38b9c493f3c@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev> <383162.patch.b38b9c493f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#discussion_r1975960077
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    postFetch = ''
> +      cd "$out"
> +      >$out/COMMIT git rev-parse HEAD
> +      >$out/LOOP_COMMIT sed -ne 's:^\s*github.com/lightninglabs/loop\s\(.*\):\1:p' go.mod
> +      >$out/POOL_COMMIT sed -ne 's:^\s*github.com/lightninglabs/pool\s\(.*\):\1:p' go.mod
> +      >$out/TAP_COMMIT sed -ne 's:^\s*github.com/lightninglabs/taproot-assets\s\(.*\):\1:p' go.mod
> +      find -name .git -print0 | xargs -0 rm -rf
> +    '';

i don't really like this hack

maybe just hardcode the commits into the package.nix file and leave instructions in the comment for the next person to describe how to obtain them (i.e. `grep FOO go.mod`)?

have a look here for an example:

https://github.com/NixOS/nixpkgs/blob/f5d2974534b74da639ee04c09b9d146b28950ecd/pkgs/by-name/bl/blockbook/package.nix#L21
+
https://github.com/NixOS/nixpkgs/blob/f5d2974534b74da639ee04c09b9d146b28950ecd/pkgs/by-name/bl/blockbook/package.nix#L40
