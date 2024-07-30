From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Tue, 30 Jul 2024 16:41:31 +0000
Message-ID: <313440.c2258774829@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2258774829
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was about to argue this is a release with new functionality (Wouldn't explicit sync count as "new functionality?"), but I'm guessing there's breaking changes and that's why it's blocked from stable?

Fundamentally the nvidia drivers are really hostile to runtime updates, since that involves updating the userspace parts while the kernel parts require a reboot (or module juggling) to update. Until we have a way to pin the nvidia userspace libraries it is unlikely updates will be backported to stable.
