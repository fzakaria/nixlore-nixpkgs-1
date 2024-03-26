From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-09-14 -> unstable-2023-12-31
Date: Tue, 26 Mar 2024 00:46:54 +0000
Message-ID: <273694.c2019190194@nixpkgs.nixlore.dev>
In-Reply-To: <273694@nixpkgs.nixlore.dev>
References: <273694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273694#issuecomment-2019190194
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into a problem and came across this commit, which seems to have moved us from the [23.11 version](https://github.com/nix-community/home-manager/blob/d9b88b43524db1591fb3d9410a21428198d75d49/release.json) of home-manager to a version [labeled 24.05](https://github.com/nix-community/home-manager/blob/2e8634c252890cb38c60ab996af04926537cbc27/release.json).  Since it got backported, the effect is that home-manager appears to be broken on 23.11:

```
$ nix-shell -p home-manager

[nix-shell:~]$ home-manager init
Creating /home/paul/.config/home-manager/home.nix...

[nix-shell:~]$ home-manager build
trace: warning: You are using

  Home Manager version 24.05 and
  Nixpkgs version 23.11.

Using mismatched versions is likely to cause errors and unexpected
behavior. It is therefore highly recommended to use a release of Home
Manager that corresponds with your chosen release of Nixpkgs.

If you insist then you can disable this warning by adding

  home.enableNixpkgsReleaseCheck = false;

to your configuration.
```

From what I've seen, most people don't use the nixpkgs version of home-manager, and it's kind of late to do anything about it, I suppose, but for future reference @zeorin did this actually work out for you? Or was it a mistake to backport this change?
