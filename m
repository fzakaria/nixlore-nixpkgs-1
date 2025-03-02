From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Sun, 02 Mar 2025 12:53:51 +0000
Message-ID: <350097.c2692718007@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2692718007
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "drop your SSH key into /root/.ssh/authorized_keys" has been the intended-ish way of getting access to the Hydra-built aarch64 SD image on headless systems

Thinking about it, do you think it would make more sense to enable `authorizedKeysInHomedir` in the prebuilt images, or by default whenever no pubkeys are declaratively authorized?

The latter would likely cover a broad set of situations where it would make more sense, but I'm concerned about the behaviour being *more* surprising: declaratively adding keys for one user, would break access for others if they still used `~/.ssh/authorized_keys`.
