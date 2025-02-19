From: "dxmh" <dxmh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --appimage tries to execute /bin/bash
Date: Wed, 19 Feb 2025 11:01:36 +0000
Message-ID: <293090.c2668301665@nixpkgs.nixlore.dev>
In-Reply-To: <293090@nixpkgs.nixlore.dev>
References: <293090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293090#issuecomment-2668301665
X-GitHub-Login: dxmh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `exec: Failed to execute process '/run/firejail/appimage/AppRun': The file specified the interpreter '/bin/bash', which is not an executable command.`

For what it's worth, I managed to workaround this error by [enabling envfs](https://mynixos.com/nixpkgs/option/services.envfs.enable):

```nix
# Fuse filesystem that returns symlinks to executables based on the PATH 
# of the requesting process. This is useful to execute shebangs on NixOS
# that assume hard coded locations in locations like /bin or /usr/bin etc.
services.envfs.enable = true;
```

However, I'm still unable to run my AppImage for other reasons (`NixOS cannot run dynamically linked executables intended for generic linux environments out of the box. For more information, see: https://nix.dev/permalink/stub-ld`).
