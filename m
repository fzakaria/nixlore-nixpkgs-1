From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Fri, 04 Jul 2025 16:37:31 +0000
Message-ID: <422355.c3036850858@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355#issuecomment-3036850858
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `systemd-modules-load.service` the best available target? Are there any others that start later, that don't need the graphics drivers added at startup? Maybe it would be better to start after `multi-user.target` or something like that?

I feel like adding an option doesn't really solve the problem, visibility/discoverability. I wouldn't add an option, I would update documentation (NixOS wiki, `systems.ollama.enable`, etc).

I'll see if I can figure out something better when I have a bit more time. Thanks, and good luck.
