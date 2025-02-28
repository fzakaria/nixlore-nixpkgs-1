From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Fri, 28 Feb 2025 20:41:11 +0000
Message-ID: <383162.rc1975988087@nixpkgs.nixlore.dev>
In-Reply-To: <383162.rc1975960077@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev> <383162.rc1975960077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#discussion_r1975988087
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

okay, it seems this is really being used that way ... let's keep it then 👍
