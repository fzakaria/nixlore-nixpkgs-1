From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Thu, 11 Jul 2024 12:23:22 +0000
Message-ID: <318599.c2222796240@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2222796240
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Do the fix as `services.fcgiwraps`, keep `services.fcgiwrap` unchanged.
>   (As suggested by @bendlas.)

https://github.com/NixOS/nixpkgs/pull/324923 goes with `services.fcgiwrap.instances`.
That should allow both to co-exist on stable after back-porting the
multi-instance module.

>   * This allows trivial backporting of this change to stable without breakage.
>   * Also reduces damage and allows users to switch back if we find that the fix is not quite correct.
>   * Lets stable users choose whether fixing a Local Privilege Escalation is something they need to fix now or with the next release.
> * Immediately wrap an eval warning around `services.fcgiwrap`, land that in unstable and stable.

This is a bit trickier for the consumer modules that we have in nixpkgs
for stable; My current plan is to migrate them to the multi-instance module
while keeping insecure defaults in the consumers not to break them, adding
some option to override those.
