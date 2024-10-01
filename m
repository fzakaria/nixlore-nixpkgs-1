From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphite: add systemd slice
Date: Tue, 01 Oct 2024 18:06:36 +0000
Message-ID: <343553.rc1783292099@nixpkgs.nixlore.dev>
In-Reply-To: <343553.patch.e57c48ee2ec7@nixpkgs.nixlore.dev>
References: <343553@nixpkgs.nixlore.dev> <343553.patch.e57c48ee2ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343553#discussion_r1783292099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
> @@ -413,6 +418,11 @@ in {
>        cfg.carbon.enableCache || cfg.carbon.enableAggregator || cfg.carbon.enableRelay ||
>        cfg.web.enable || cfg.seyren.enable
>       ) {
> +      systemd.slices.system-graphite = {
> +        description = "Common slice for all graphite services";

Ref. https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Description=, I think this is better named something like "Graphite Graphing System Slice".
