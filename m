From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mitmproxy: init
Date: Thu, 10 Jul 2025 02:53:07 +0000
Message-ID: <421815.rc2196394881@nixpkgs.nixlore.dev>
In-Reply-To: <421815.rc2184732953@nixpkgs.nixlore.dev>
References: <421815@nixpkgs.nixlore.dev> <421815.rc2184732953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421815#discussion_r2196394881
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mitmproxy.nix b/nixos/tests/mitmproxy.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +      t.assertEqual("success", curl("http://localhost:8000/old", True))
> +
> +      machine.send_key("ctrl-c")
> +
> +      # replay
> +
> +      curl("http://localhost:8000/reset", False)

Yeah it's not really necessary, I'll remove it.
