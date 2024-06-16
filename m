From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add a name option to all systemd units
Date: Sun, 16 Jun 2024 13:02:06 +0000
Message-ID: <297726.c2171580145@nixpkgs.nixlore.dev>
In-Reply-To: <297726@nixpkgs.nixlore.dev>
References: <297726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297726#issuecomment-2171580145
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp Thanks for the write-up!

I'll migrate my servers to your new approach and report back in case I find any issues.

I think having this evaluation-time checking is extremely useful.

> upstream units (that are coming from systemd itself or from derivations added through `systemd.packages`), are not known by nix at eval time

I'm not a huge fan of upstream units. Often they are wrong, and for NixOS we generally want `requiredBy`:

```nix
requiredBy = [ "multi-user.target" ];
```

so that things fail loudly on configuration-switch; most upstream units do not account for that.
