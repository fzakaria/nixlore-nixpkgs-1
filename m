From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Mon, 09 Sep 2024 12:33:12 +0000
Message-ID: <334557.c2338002356@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2338002356
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but that's the correct behaviour

This is debatable. Just based on the wording of `activating` and `active`, I'd argue that it's not the correct behavior.

> consider if you want to order some other service After `renovate` - the only way systemd will know to do the right thing is if `renovate` is Type=oneshot, the process ends, and then the next jobs/service is started.

You can use `ExecStopPost=` or `OnSuccess=`, which would be the intended way to handle this for regular services, too. You could also replace the main script of the renovate service to run some task afterward. There are definitely multiple ways to support that use-case, if it is actually a use-case people have, as I personally don't have a use-case for something like that.
