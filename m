From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.11.7212 -> 6.4.6.1370
Date: Mon, 31 Mar 2025 16:50:36 +0000
Message-ID: <393649.c2766814896@nixpkgs.nixlore.dev>
In-Reply-To: <393649@nixpkgs.nixlore.dev>
References: <393649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2766814896
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update, just in case someone else is also working on this:

Maybe I did something wrong: In contrast to [what I claimed two days ago](https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2763310426), `ZoomLauncher` is actually fixed by using the elf interpreter trick.  However, Zoom uses all CPUs while its main window is visible.  From looking at `top`, it seems it continuously starts and terminates `ZoomWebviewHost`.  I suspect there is a problem with `ZoomWebviewHost`, but this needs to be investigated further, probably by comparing the behaviour `ZoomWebviewHost` when started inside or outside of an `buildFHSenv`.
