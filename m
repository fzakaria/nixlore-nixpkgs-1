From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 20 May 2025 16:50:38 +0000
Message-ID: <379731.c2895187886@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2895187886
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As someone who makes daily use of gnome-keyring's SSH support, I'd love to help get this PR to the finish line. What do you need, @nezia1 and reviewers?

Hey, I haven't had much time lately to work on bigger PRs like this one, so I'd really appreciate it. From what I've gathered from the reviews, what's left to figure out is: 

1. Whether we want to use systemd to manage the environment variable or stick with the `/etc/profile` approach. @jtojnar's take on the matter is that everything needs to be managed with systemd ideally, my take is that we should take the `/etc/profile` route with it as some display managers will not work correctly with systemd's environment (some apps might not get started with systemd and instead get launched by the compositor itself, which can make environment variables set with systemd not be brought in the environment)
2. @zimbatm mentioned proper cleanup, as `$out/etc/xdg/autostart/gnome-keyring-ssh.desktop` still seems to be around despite the module being de-activated (the file might not be clobbered properly)
3. Adding release notes, explaining the changes and the new module
