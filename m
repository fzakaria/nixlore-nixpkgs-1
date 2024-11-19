From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 18:52:34 +0000
Message-ID: <357152.c2486495505@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486495505
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you perhaps use `coredumpctl list` to see the signal that the process crashed with?

`coredumpctl list` gives me [this](https://github.com/user-attachments/files/17819911/coredump.txt). Those are specifically the lines from last time I tried, which was the same session as the one the file I attached comes from. There's nothing after that. Again I don't know how to read or search for any of that, maybe I'm doing this wrong, not a troubleshooting person :p From what I can tell though, it seems to have crashed with SIGABRT?

> Could try removing shader caches? There are probably multiple folders with `shader` in the name in `~/cache/`.

Oh yeah, there were folders named `mesa_shader_cache`, `mesa_shader_cache_db` and `qtshadercache-x86_64-little_endian-lp64`, I removed them in tty after rebuilding back into driver verison 560, and then I tried to log into Plasma Wayland, but it sadly didn't work.
