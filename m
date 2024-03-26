From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 14:55:16 +0000
Message-ID: <269518.c2020658445@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2020658445
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've added a systemd user service to the module (I will put it behind a configuration flag later), which ALMOST works, however whenever I run it it turns off my wifi support (????, how?).
I'll check this out on my desktop PC later today.
If anyone knows what better `.target`s to use, or how to better setup the service dependency tree, please do tell me.

If I run
```sh
systemctl stop --user mouse-actions.service
```
right after it the wifi comes back. And if I restart it
```sh
systemctl restart --user mouse-actions.service
```
It goes away instantly. Very weird.
