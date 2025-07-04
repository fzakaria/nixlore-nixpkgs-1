From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mitmproxy: init
Date: Fri, 04 Jul 2025 08:35:10 +0000
Message-ID: <421815.rc2184738528@nixpkgs.nixlore.dev>
In-Reply-To: <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
References: <421815@nixpkgs.nixlore.dev> <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421815#discussion_r2184738528
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mitmproxy.nix b/nixos/tests/mitmproxy.nix
> @@ -0,0 +1,129 @@
> [...]
> +      # rewrite
> +
> +      t.assertEqual("fail", curl("http://localhost:8000/old", False))
> +
> +      machine.send_chars("mitmdump -s ${addonScript}\n")
> +      machine.wait_for_open_port(8080)
> +
> +      t.assertEqual("success", curl("http://localhost:8000/old", True))

So the endpoint is only rewritten though the proxy, right?
