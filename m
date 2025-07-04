From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mitmproxy: init
Date: Fri, 04 Jul 2025 08:41:44 +0000
Message-ID: <421815.rc2184750560@nixpkgs.nixlore.dev>
In-Reply-To: <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
References: <421815@nixpkgs.nixlore.dev> <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421815#discussion_r2184750560
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mitmproxy.nix b/nixos/tests/mitmproxy.nix
> @@ -0,0 +1,129 @@
> [...]
> +      # https://docs.mitmproxy.org/stable/concepts/certificates/#using-a-custom-certificate-authority
> +      machine.succeed("mkdir -p ~/.mitmproxy")
> +      machine.succeed("ln -s ${caCert} ~/.mitmproxy/mitmproxy-ca.pem")
> +
> +      machine.succeed("counter >/dev/null &")
> +      machine.wait_for_open_port(8000)
> +
> +      # rewrite

Maybe link to the docs here and in the `replay` section, if any interesting page exists? like:

- https://docs.mitmproxy.org/stable/mitmproxytutorial-modifyrequests/
- https://docs.mitmproxy.org/stable/mitmproxytutorial-replayrequests/
