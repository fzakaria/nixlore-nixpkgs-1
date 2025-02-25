From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: replace the bundled ruff binary
Date: Tue, 25 Feb 2025 07:13:45 +0000
Message-ID: <384869.c2680894362@nixpkgs.nixlore.dev>
In-Reply-To: <384869@nixpkgs.nixlore.dev>
References: <384869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384869#issuecomment-2680894362
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ships with a bundled binary, because there it's not guaranteed that the environment will provide one and so it can fallback to a default version.

Maybe setting the config default was not the right choice. What if we just replace the bundled binary with a symlink, so no settings are modified and the behavior is the same as before, but with a working binary:

```nix
  postInstall = ''
    # check that the binary was not moved away before overriding
    test -x "$out/$installPrefix/bundled/libs/bin/ruff"
    ln -sf ${lib.getExe ruff} "$out/$installPrefix/bundled/libs/bin/ruff"
  '';
```
