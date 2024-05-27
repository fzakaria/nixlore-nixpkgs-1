From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit_gnome: move to pkgs/by-name, use finalAttrs
Date: Mon, 27 May 2024 14:15:17 +0000
Message-ID: <315057.c2133575108@nixpkgs.nixlore.dev>
In-Reply-To: <315057@nixpkgs.nixlore.dev>
References: <315057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315057#issuecomment-2133575108
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is definitely not supposed to be executed directly from the terminal, but rather it should be executed as a systemd service.

My original motivation for this PR was this, since a lot of people use [the full path](https://github.com/search?q=%24%7Bpkgs.polkit_gnome%7D%2Flibexec%2Fpolkit-gnome-authentication-agent-1&type=code) to execute it as a systemd service, it would look cleaner if `lib.getExe` was used.
