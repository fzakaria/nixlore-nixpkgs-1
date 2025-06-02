From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 15:01:55 +0000
Message-ID: <413202.c2931153810@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-2931153810
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also does it work with a kernel > 6.13.6?

Yes, if as far as I can tell, at least for my CPU Ryzen 5 7600, microcode for it from platomov's repo is signed by AMD, and it loads perfectly.

Which wouldn't otherwise be possible, without turning the verification explicitly off using something like this (NOT RECOMMENDED):

```nix
boot.kernelParams = [ "microcode.amd_sha_check=off" ];
```
