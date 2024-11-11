From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 18:43:51 +0000
Message-ID: <354645.rc1837069331@nixpkgs.nixlore.dev>
In-Reply-To: <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837069331
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/objdump.patch b/pkgs/by-name/rp/rpm-sequoia/objdump.patch
> @@ -0,0 +1,18 @@
> [...]
> +@@ -27,7 +27,10 @@ fn symbols() -> anyhow::Result<()> {
> +         }
> +     };
> +
> +-    let cmd = Command::new("objdump")
> ++    let cmd = Command::new("bash")
> ++        .arg("-c")
> ++        .arg("exec $OBJDUMP $*")

nit: `exec "$OBJDUMP" "$@"` is more correct in case any arguments contain spaces – or we could just `Command::new("@OBJDUMP@")` and use `replaceVars` on the patch.
