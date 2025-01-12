From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Sun, 12 Jan 2025 20:56:20 +0000
Message-ID: <372422.c2585913471@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-2585913471
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a general problem with any wine version provided with Lutris that is based on https://github.com/Open-Wine-Components/umu-launcher

Would like to see it fixed but I am probably the wrong person for the task.

Observations:
- `wine-ge-8-26-x86_64` works, probably because it was made before umu was a thing.
- `UMU-Proton-9.0-2` `UMU-Latest` `ge-proton` all fail with an error because they try to run umu-run.
- `~/.local/share/lutris/runtime/umu/umu-run` and `umu-run.py`(symlink to `umu-run`) is an executable with a shebang `#!/usr/bin/python3` so that probably explains why it doesn't run on NixOS.

This needs to be solved because umu-run is probably the thing that will be recommended to run windows games on linux going forward.
