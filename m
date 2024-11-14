From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 14 Nov 2024 20:33:52 +0000
Message-ID: <332699.rc1842855380@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.8572051ce8fb@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.8572051ce8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1842855380
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taler/common/nodes.nix b/nixos/tests/taler/common/nodes.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +            settings = {
> +              # https://docs.taler.net/libeufin/setup-ebics-at-postfinance.html
> +              nexus-ebics = {
> +                # == Mandatory ==
> +                CURRENCY = FIAT_CURRENCY;
> +                # Bank
> +                HOST_BASE_URL = "https://isotest.postfinance.ch/ebicsweb/ebicsweb";

This means the test at [line 231](https://github.com/NixOS/nixpkgs/blob/9425b7cc6895eba722c1080b35addc6992d38496/nixos/tests/taler/tests/basic.nix#L231) doesn't run in this suite, since the `curl` to an external URL fails -- is that the idea? Would it be possible to run a service as part of the test and point `HOST_BASE_URL` there?
