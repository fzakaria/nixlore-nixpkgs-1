From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Tue, 20 Feb 2024 14:34:15 +0000
Message-ID: <283285.c1954345569@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#issuecomment-1954345569
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

I think I have found the way to create "host#xxx.json".
1. Open Chromium/Chrome
2. Log in your google account
3. Install CRD extension from https://chromewebstore.google.com/detail/chrome-remote-desktop/inomeogfingihgjfjlpeplalcfajhgai
4. visit https://remotedesktop.google.com/access
5. Scroll down to the bottom of page and click "Turn on" set up remote access on this device.
6. Name your host, set up secret pin.
7. In my case, KDE wallet pops up and asks for password.
8. Now you should have host#xxx.json in ~/.config/chrome-remote-desktop/

In order to make https://remotedesktop.google.com/access show that your host is "Online",
you have to create the following symlink. I don't know how to achieve this in mkDerivation.
`$ sudo ln -s $out/opt/google/chrome-remote-desktop /opt/google/chrome-remote-desktop`
Then refresh https://remotedesktop.google.com/access, now your host should be displayed as "Online".
From another PC, I am able to enter the secret pin and login. However, it freezes at this screen.

![crd](https://github.com/NixOS/nixpkgs/assets/45731313/931a8323-880c-4a16-9fc9-f58b75d8228b)

When I examine the service log, I get:
```
$ journalctl -b -u chrome-remote-desktop@namin
Feb 20 21:06:38 tokyo chrome-remote-desktop[65951]: [0220/210638.601711:ERROR:fractional_input_filter.cc(39)] Event has incomplete fractional coordinates.
```
