From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Thu, 12 Sep 2024 18:13:11 +0000
Message-ID: <339310.rc1757352626@nixpkgs.nixlore.dev>
In-Reply-To: <339310.patch.afc13bce08a0@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev> <339310.patch.afc13bce08a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#discussion_r1757352626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -198,6 +198,7 @@ in
>              IOSchedulingClass = cfg.daemonIOSchedClass;
>              IOSchedulingPriority = cfg.daemonIOSchedPriority;
>              LimitNOFILE = 1048576;
> +            Delegate = "yes";

Should it be conditional on `cfg.settings.use-cgroups`? or does this just not afect anything if `use-cgroups = false`
