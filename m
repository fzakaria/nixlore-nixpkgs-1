From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] goverlay: 0.7.1 -> 1.2
Date: Thu, 26 Dec 2024 19:45:26 +0000
Message-ID: <368202.c2563056342@nixpkgs.nixlore.dev>
In-Reply-To: <368202@nixpkgs.nixlore.dev>
References: <368202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368202#issuecomment-2563056342
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update @Chais!!

Just for reference, I was originally getting a build error:

```An unhandled exception occurred at $0000000000444A56:
EThread: Failed to create new thread
  $0000000000444A56
  $0000000000444E71
  $0000000000937974
  $0000000000935AD8
  $000000000052F9BA
  $00000000005AAB8B
  $00000000004056F6
  $00000000004051E3
  $000000000040343F
  $0000000000408CE3
  $000000000040B9C9
```

This was one of the reasons why [I removed myself as maintainer on goverlay](https://github.com/NixOS/nixpkgs/pull/351523), but finally tracked the issue down to a bug in lazarus: https://bugs.gentoo.org/937421.

I just had this option set in my NixOS config:
```nix
nix.daemonCPUSchedPolicy = "idle"
```
Temporarily removing this allows me to build the package again.
