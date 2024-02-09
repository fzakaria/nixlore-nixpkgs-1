From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Fri, 09 Feb 2024 15:50:57 +0000
Message-ID: <284814.c1936168205@nixpkgs.nixlore.dev>
In-Reply-To: <284814@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#issuecomment-1936168205
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unfortunate for me... but this PR breaks my workflow 😞
> 
> the `systemd` hardening in this module just doesn't work for my usage and there isn't an easy way to undo it with this PR currently [this](https://github.com/aanderse/nix/blob/main/nixos/modules/github-runner/default.nix) is what i'm doing... though what i would really love is a way to simply strip out the `systemd` hardening in this module and then i wouldn't need to resort to the hacks i use in the link provided
> 
> @veehaitch given the direction this PR is taking the module is there anything you can recommend for me? 🙇‍♂️

With the latest version of this PR, you should be able to use `services.github-runners` directly without any hacks; `serviceOverrides` should do the job.
