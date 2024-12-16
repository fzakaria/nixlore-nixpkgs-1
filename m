From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Xfce 4.20
Date: Mon, 16 Dec 2024 18:30:06 +0000
Message-ID: <353048.c2546350855@nixpkgs.nixlore.dev>
In-Reply-To: <353048@nixpkgs.nixlore.dev>
References: <353048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353048#issuecomment-2546350855
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/3566ab7246670a43abd2ffa913cc62dad9cdf7d5/pkgs#package-updates

##### Reviewed points

- [ ] package name fits guidelines
- [ ] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More:

- [x] desktop looks good
- [x] thunar looks good
- [x] xfce terminal looks good
- [x] panel plugins `applicationsmenu`, `launcher`, `pager`, `xfce4-verve-plugin`, `tasklist`, `systray`, `xfce4-clipman-plugin`, `pulseaudio`, `xkb`, `cpugraph`, `systemload`, `datetime`, `actions` look alright and are able to perform their basic actions

##### Comments

*   Everything tested after rebasing the branch onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/3566ab7246670a43abd2ffa913cc62dad9cdf7d5).

*   It seems that the workspace background settings got broken with this update: When selecting a wallpaper file and leaving the checkbox "Apply to all workspaces" ticked, the change is only applied to the first workspace, the other workspaces still sport the default image with the Xfce mouse.  Deselecting the checkbox is needed to change the wallpaper of other workspaces.

    I found https://gitlab.xfce.org/xfce/xfdesktop/-/issues/294 and https://gitlab.xfce.org/xfce/xfdesktop/-/merge_requests/126 ; they might be related to the problem, but I haven't had enough time to investigate further.

*   In any case, that bug should not be a blocker.  I haven't found any further issues, let alone any serious bugs.  I approve and recommend merging the pull request at hand.

*   @bobby285271 , thank you for preparing this! As an Xfce user, I really appreciate your work!
