From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sun, 08 Sep 2024 17:43:05 +0000
Message-ID: <334557.c2336766890@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2336766890
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that the benefit of oneshot here is that it's blocking, meaning services specified as `After` wouldn't run until this exits, which is the behavior I think is most desirable.

If you are planning to run tasks after the main process exits, you should use `ExecStartPost=` or `OnSuccess=`, which are made to deal with this use case. `oneshot` services make sense for programs/services that run *very* short tasks, like setting up a WireGuard interface (see `networking.wireguard`) or setting your CPU governor (see `powerManagement.cpuFreqGovernor`). It is wrong semantically if your service runs for a long time, but is shown as `activating` in systemd.

To use a different service/job model as a comparison. This would be like running a Kubernetes Job that has a readiness probe attached to its Pod that will never succeed. Now, at least with systemd, you *do* get the benefit that services that depend on a `oneshot` service will be started once it becomes inactive again. This makes a lot of sense in cases where such `oneshot` services set something up for downstream services to make use of, but in the case of renovate, this is an antipattern in my opinion.
