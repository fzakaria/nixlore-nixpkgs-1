From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.testers.runNixOSTest failure (OSError: AF_UNIX path too long) when test name is "long" on macOS
Date: Sun, 30 Mar 2025 15:55:34 +0000
Message-ID: <345911.c2764623947@nixpkgs.nixlore.dev>
In-Reply-To: <345911@nixpkgs.nixlore.dev>
References: <345911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345911#issuecomment-2764623947
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * nix-darwin does not use sandbox (IIUC), so TMPDIR set before I run my command should work
> 
> That's correct, but the env variables of the build process (regardless of sandbox status) are reset anyway.

Ahh, that makes sense then!

> > * inside the linux builder, `OSError: AF_UNIX path too long` shouldn't happen, as this is a macOS limitation.
> 
> Does the error look like @krostar's excerpt? Because that error did not happen inside the Linux builder, it happened for the Python process that runs the test driver on macOS.

Yep, looks like exactly that!
