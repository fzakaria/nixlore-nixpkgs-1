From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/greenclip: restart daemon if it exits
Date: Sun, 21 Apr 2024 08:39:14 +0000
Message-ID: <303859.rc1573673486@nixpkgs.nixlore.dev>
In-Reply-To: <303859.patch.6f51d654868c@nixpkgs.nixlore.dev>
References: <303859@nixpkgs.nixlore.dev> <303859.patch.6f51d654868c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303859#discussion_r1573673486
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/greenclip.nix b/nixos/modules/services/misc/greenclip.nix
> @@ -18,7 +18,11 @@ in {
>        description = "greenclip daemon";
>        wantedBy = [ "graphical-session.target" ];
>        after    = [ "graphical-session.target" ];
> -      serviceConfig.ExecStart = "${cfg.package}/bin/greenclip daemon";
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/greenclip daemon";
> +        OOMScoreAdjust = "-999";

Glad to see work on improving the reliability of daemons! `Restart = "always"` looks great to have!

By setting `OOMScoreAdjust` to `-999`, this is hinting to the kernel/systemd-oomd to not kill this service, even if the kernel/systemd-oomd thinks that's the best option, all options considered. Bear in mind that in these situations, a process will be killed. The question is which one.

Do we have good reason to overrule in this case?

Grepping through nixpkgs for `OOMScoreAdjust` and I see that we typically only set this to a large negative value for cases like hypervisors (where I guess killing the hypervisor is particularly disruptive, and strictly worse than killing a guest).

By setting `OOMScoreAdjust`, we risk keeping this process alive too long, even if it's memory leaking. We should only set this when we have a decent case for incurring that risk.

I see greenclip persists its clipboard history to disk ( https://github.com/erebe/greenclip/blob/b98bb1d3487cc192a5771579d21674ca9480a9b3/src/Main.hs#L44 ), so it's not clear what value avoiding a restart offers?

Unless we have a strong reason to override `OOMScoreAdjust`, I'd suggest removing this, and keeping the improvement of setting `Restart = "always"`.
