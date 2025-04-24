From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Thu, 24 Apr 2025 07:59:05 +0000
Message-ID: <372170.c2826712177@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2826712177
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried modularizing an existing service and found a case where I needed the value of `config.security.wrapperDir`. The simple solution was to add a `securityWrapperDir` option to the interface of my module and explicity pass it through, but do we have a better way of doing? Are the specifics of adding `fusermount3` to my `PATH` an artifact of using NixOS and not within the scope of the portable module?

I see this PR as a first step. It includes the minimal feature-set which happen to be systemd units.
If additional features are needed. Such as:

@ehmry 

> securityWrapperDir

or 

@anderse

> create system users
> place files under /etc
> set runtime parameters of the linux kernel, as set by sysctl
> add packages to the global system environment
> open ports in the system firewall

We could add these options in future PRs.
Although there should be some limit about the forwarded options, because it could get confusing rather quickly, how these things are mapped under the hood. Good documentation would help a lot.
