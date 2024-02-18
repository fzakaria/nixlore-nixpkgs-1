From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Add pipewire support
Date: Sun, 18 Feb 2024 21:43:10 +0000
Message-ID: <283572.c1951454087@nixpkgs.nixlore.dev>
In-Reply-To: <283572@nixpkgs.nixlore.dev>
References: <283572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283572#issuecomment-1951454087
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: I don't see an error about libgpg. The pipewire error is in the client logs, after the popup to select the first display:
```
2024-02-18 22:37:52.308 D [Main Thread] Start signal received.
2024-02-18 22:37:52.308 D [Main Thread] Opening the PipeWire remote.
2024-02-18 22:37:52.309 W [Main Thread] dlopen( libpipewire-0.3.so.0 ) failed.
2024-02-18 22:37:52.309 W [Main Thread] dlerror() says:libpipewire-0.3.so.0: cannot open shared object file: No such file or directory
2024-02-18 22:37:52.309 E [Main Thread] One of following libraries is missing on your system:
 - PipeWire (libpipewire-0.3.so.0) drm (libdrm.so.2)
```
It will only be used, when running it on wayland.

I have rebased the PR on master.
