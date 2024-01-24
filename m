From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Wed, 24 Jan 2024 16:17:24 +0000
Message-ID: <278969.c1908461279@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1908461279
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't puttint the CDI files somewhere in /run and use [environment.etc](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=environment.etc) to symlink to that location would take care of the removal in /etc/cdi?

If we use e.g. `tmpfiles.d` instead of `environment.etc`.

> There is a good amount of logic that nvidia-ctk cdi generate is doing that we definitely don't want to replicate the complexity of managing in nix directly. I think doing this once at bootup is the right choice

Maybe. I'm still unfamiliar with its details. The task it's solving sounds like it shouldn't require anything more than a simple static config. The jetpack-nixos's experience is definitely very relevant. We can start with the current implementation and see if we can improve later.

Also thanks a lot for your work upstream!
