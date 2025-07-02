From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/varnish: turn listen addresses into structured config
Date: Wed, 02 Jul 2025 08:04:09 +0000
Message-ID: <421481.rc2179400599@nixpkgs.nixlore.dev>
In-Reply-To: <421481.patch.8046e4a6f8e4@nixpkgs.nixlore.dev>
References: <421481@nixpkgs.nixlore.dev> <421481.patch.8046e4a6f8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421481#discussion_r2179400599
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/varnish.nix b/nixos/tests/varnish.nix
> @@ -48,6 +68,17 @@ in
> [...]
> +    a_args = [ a for a in args if a.startswith("a ")]
> +    assert a_args == [
> +      "a 0.0.0.0:80,HTTP",
> +      "a proxyport=0.0.0.0:8080,PROXY",
> +      "a @asdf,HTTP",
> +      "a /run/varnishd/client.http.sock,HTTP,user=varnish,group=varnish,mode=660",
> +      "a 0.0.0.0:81"  # the legacy `http_address` option
> +    ], (a_args, args, cmdline)

my impression is that we could also test this at evaluation time. Because why schedule a build and run multiple VMs if this string already has the wrong structure in `config.systemd.services.varnish.foo.ExecStart`?
I mean, this could be a nix assert somewhere in the test nix file.

also, we wouldn't even see this error message if the port 80 part is already wrong because we would run into the timeout in line 69.
