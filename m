From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waypipe: vulkan application crashes
Date: Mon, 29 Sep 2025 15:55:56 +0000
Message-ID: <416495.c3347806151@nixpkgs.nixlore.dev>
In-Reply-To: <416495@nixpkgs.nixlore.dev>
References: <416495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416495#issuecomment-3347806151
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this command
```bash
waypipe ssh --no-gpu 13.37.13.37 -- alacritty
```
I don't think this issue belongs on the nixpkgs tracker and should be closed.

--no-gpu will still use the remote host GPU, but instead of sending GPU commands over the pipe it captures the framebuffer, encodes it and decodes again on the client. (I just ran into this issue waypiping from ChromeOS to my desktop)
