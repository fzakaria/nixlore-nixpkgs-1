From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 14 Nov 2024 20:52:45 +0000
Message-ID: <332699.rc1842874205@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1842855380@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1842855380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1842874205
X-GitHub-Login: eljamm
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

> This means the test at [line 231](https://github.com/NixOS/nixpkgs/blob/9425b7cc6895eba722c1080b35addc6992d38496/nixos/tests/taler/tests/basic.nix#L231) doesn't run in this suite, since the curl to an external URL fails -- is that the idea?

That's correct. If we can connect to the PostFinance platform, then we run the Nexus' currency conversion test, else we skip it. This was done because the NixOS test doesn't have access to the internet unless it's ran interactively, which is indicated with [a message](https://github.com/NixOS/nixpkgs/blob/9425b7cc6895eba722c1080b35addc6992d38496/nixos/tests/taler/tests/basic.nix#L7-L12) at the beginning.

> Would it be possible to run a service as part of the test and point `HOST_BASE_URL` there?

Only if we can run an EBICS/PostFinance server, which I don't think exists in nixpkgs, yet. I also don't know if any self-hostable solutions exist either or how much effort it is to package them it they do.
