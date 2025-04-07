From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Mon, 07 Apr 2025 13:31:05 +0000
Message-ID: <396168.c2783355222@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2783355222
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's fine but I think we shouldn't outright deny SELinux from existing and work being done.

I agree.

> looking at apparmor might be a more fruitful route:
> 
> https://discourse.nixos.org/t/apparmor-on-nixos-roadmap/57217

As someone who maintains [roddhjav-apparmor-rules](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix#L33) (effectively broken on NixOS), I can say that apparmor is very very hard to work with in the current state of NixOS.

Using existing rules repositories like roddhjav-apparmor-rules (apparmor.d) is not feasible, as it is specifically made for FHS distros, and to enable proper apparmor support on NixOS, we would need to maintain a rule repo ourselves. The reason is that these rules often contain [hardcoded paths](https://github.com/roddhjav/apparmor.d/blob/4c67b21bf3f800003f0f734162ecdb0a9c4c7dfe/apparmor.d/profiles-g-l/hwinfo#L34), and to patch them we would need to do:

```
substituteInPlace hello.rule --replace-fail '/usr/share/hello' '${hello}/share/hello'
```

and repeat for every one of these hardcoded paths we have in there...


If adding SELinux support to NixOS is any easier, then I do not think we should block it just because another solution like "apparmor" is better.
