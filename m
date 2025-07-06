From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: add `nextcloud.nginx.enableFastcgiRequestBuffering` option
Date: Sun, 06 Jul 2025 10:53:42 +0000
Message-ID: <419120.rc2188161903@nixpkgs.nixlore.dev>
In-Reply-To: <419120.patch.0a4c03ed81dc@nixpkgs.nixlore.dev>
References: <419120@nixpkgs.nixlore.dev> <419120.patch.0a4c03ed81dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419120#discussion_r2188161903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -103,6 +105,17 @@ runTest (
> [...]
> +              'dd if=/dev/urandom of=testfile.bin bs=1M count=10',
> +              'curl --fail -v -X PUT --header "Transfer-Encoding: chunked" --data-binary @testfile.bin "http://nextcloud/remote.php/webdav/testfile.bin" -u ${config.adminuser}:${config.adminpass}',
> +            )
> +
> +            # Verify the local and remote copies of the file are identical.
> +            client_hash = client.succeed("nix-hash testfile.bin").strip()
> +            nextcloud_hash = nextcloud.succeed("nix-hash /var/lib/nextcloud-data/data/root/files/testfile.bin").strip()
> +            assert client_hash == nextcloud_hash, f"File hashes do not match {client_hash=} {nextcloud_hash=}"

Just as a hint for the future: it's now possible to write e.g. `t.assertEqual(client_hash, nextcloud_hash)` with `t` being a subclass of Python's [`unittest.TestCase`](https://docs.python.org/3/library/unittest.html#unittest.TestCase) class. This has the benefit that you'll get error messages showing the diff of the two inputs for free.

Obviously not going to block on this, though.
