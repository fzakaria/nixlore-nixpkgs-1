From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 20 Dec 2023 11:58:50 +0000
Message-ID: <271342.rc1432626448@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430857737@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430857737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1432626448
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitLab, kernel, linuxHeaders }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ryzen_smu-${kernel.version}";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "mann1x";

The ryzen_smu programs have gone through a lot of forks themselves.

[ryzen_smu](https://gitlab.com/leogx9r/ryzen_smu) is the original ryzen_smu. It included `monitor_cpu`. [ryzen_monitor](https://github.com/hattedsquirrel/ryzen_monitor) extended `monitor_cpu` and [ryzen_monitor_ng](https://github.com/mann1x/ryzen_monitor_ng) extended `ryzen_monitor`.

To support [ryzen_monitor_ng](https://github.com/mann1x/ryzen_monitor_ng), `mann1x` forked `ryzen_smu` but hasn't merged the changes. See [here](https://github.com/mann1x/ryzen_monitor_ng#building) and [here](https://gitlab.com/leogx9r/ryzen_smu/-/issues/26#note_1666173169).

However, when I built `ryzen_monitor_ng` from [mann1x's repo](https://github.com/mann1x/ryzen_monitor_ng) it wouldn't run because of a version mismatch in `libsmu`. [kvic-z's fork of ryzen_monitor_ng](https://github.com/kvic-z/ryzen_monitor_ng) corrects the version mismatch and adds Matisse.

The patches you suggest come from yet another fork.

I do like your approach of patching the original repos. I hope it doesn't lead to conflicts between `mann1x's` fork and `moson-mo's`. Worth a try, even if it leads to a lot of patches.
