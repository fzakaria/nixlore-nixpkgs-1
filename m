From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Fri, 22 Aug 2025 13:09:45 +0000
Message-ID: <399463.c3214328712@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#issuecomment-3214328712
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plugins should work by overriding the `plugins` argument of the package.

I've seen that, thanks! But I noticed @BenediktSeidl also had to define some package dependencies so the binaries are accessible from the PATH environment of the plugins. Is it possible to define the plugins with their dependencies?


He also just commented in the NixOS Discourse thread: https://discourse.nixos.org/t/review-of-my-first-nixos-overlay-package-check-mk-agent/13401/4 I'll just leave his comment here fyi:
> also interesting that they extract it from a rpm package. i think it should be relatively easy to build it from source.

Here's how he does it: https://github.com/BenediktSeidl/nixos-check_mk_agent-overlay/blob/0c5461a46fb1598637f947d2948c6e1b114ccdf1/pkgs/check_mk_agent/default.nix#L10-L16
Is there a reason you extract it from the RPM?
