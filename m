From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sun, 15 Sep 2024 05:35:21 +0000
Message-ID: <337212.rc1759968641@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1759968080@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1759968080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1759968641
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/amazon-cloudwatch-agent.nix b/nixos/tests/amazon-cloudwatch-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +  {
> +    name = "amazon-cloudwatch-agent";
> +    meta.maintainers = pkgs.amazon-cloudwatch-agent.meta.maintainers;
> +
> +    nodes.machine =
> +      { config, pkgs, ... }:
> +      {
> +        services.amazon-cloudwatch-agent = {

It's the `restartTriggers` I added before the rebase. Apparently it doesn't like some of the values (I think maybe `cfg.mode`?).

Missed it earlier because ofBorg still considers the check successful despite the NixOS tests failing.
