From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 19:45:04 +0000
Message-ID: <352300.rc1823284086@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823268960@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823268960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823284086
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,114 @@
> [...]
> +    enable = lib.mkEnableOption null // {
> +      description = ''
> +        Whether to enable SCX service, a scheduler daemon with a wide variety of
> +        scheduling algorithms to improve system performance.
> +
> +        ::: {.note}
> +        This service requires a kernel with the Sched-ext feature. Generally, kernel version 6.12 and later are supported. See
> +        [kernel documentation](https://www.kernel.org/doc/html/v6.12-rc1/scheduler/sched-ext.html#switching-to-and-from-sched-ext)

A user clueless enough to see an assertion about their kernel config and not understand what it means should not be allowed near custom kernels for their own safety.
