From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Tue, 09 Sep 2025 14:15:56 +0000
Message-ID: <377827.c3270947825@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-3270947825
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m still not entirely convinced, since as shown in the examples each of the settings only contain 2 systemd options each. And they can still be confusing: for example, `User=foo` (with `users.users.foo = {…}`) causes the service to run as a stable user every run, even if `DynamicUser=true`. But the proposal, the Nix setting `stableUser` sets `DynamicUser=false` anyways.

Maybe for the time being we can merge a variable like `pkgs.systemd.allServiceHardeningOptions<version>` to start writing `serviceConfig = allServiceHardeningOptions254 // { User = "foo"; };`. We can think about ergonomics later but I can start making PRs if the opt-out configuration is agreed on.
