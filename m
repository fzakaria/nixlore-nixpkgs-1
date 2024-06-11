From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Tue, 11 Jun 2024 21:36:05 +0000
Message-ID: <318274.c2161638926@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2161638926
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this is of any use, I am running on the latest stable release of NixOS (currently 24.05), and I start the Hyprland Wayland compositor from the unstable branch straight from the TTY without a display/login manager.

It is way more likely that you're forgetting to start the `graphical-session.target` than it being something wrong with the service.

Try to run `systemctl start --user graphical-session.target` and see if this fixes the issue.
