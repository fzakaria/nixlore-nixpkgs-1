From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 03:26:23 +0000
Message-ID: <371082.rc1924641973@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1920167048@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1920167048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1924641973
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -39,5 +37,29 @@ def dropPrefix(path):
> [...]
> +
> +  outDir = os.environ["out"]
> +  nixPrefix = os.environ["NIX_STORE"]
> +
> +  os.chdir(outDir)
> +  os.makedirs("nar", exist_ok=True)
> +
> +  with open("nix-cache-info", "w") as f:

See the `os.chdir` above. It's doing this in the `$out` dir.
