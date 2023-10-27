From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian does not work with Electron 25 with `NIXOS_OZONE_WL`
Date: Fri, 27 Oct 2023 11:26:50 +0000
Message-ID: <263764.c1782750551@nixpkgs.nixlore.dev>
In-Reply-To: <263764@nixpkgs.nixlore.dev>
References: <263764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263764#issuecomment-1782750551
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for breaking Obsidian. Of course, I forgot to test on Wayland 🙃.

I already found two matching bug reports:
- https://forum.obsidian.md/t/wayland-appimage-crash/66989
- https://github.com/flathub/md.obsidian.Obsidian/issues/197

So I think it makes sense to revert to Electron 24.
The only problem I see is that Electron 24 has no further support and was [marked with known vulnerabilities in this commit last week](https://github.com/NixOS/nixpkgs/commit/359dc17237b1ca225fddb74443e9ccdae1984ef5).

Everyone not on Wayland can override the Electron version locally.

Also pinging the people who tested the pr: @sdht0 @qbit @kashw2

Edit: [This](https://github.com/NixOS/nixpkgs/commit/359dc17237b1ca225fddb74443e9ccdae1984ef5) might be a blocker, since it requires manual intervention to allow running an insecure version of Electron. I'm not sure what the best way forward is ☹️ .
