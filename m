From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs is unable to deal with permission requests
Date: Wed, 29 Apr 2026 23:25:59 +0000
Message-ID: <350991.c4348229564@nixpkgs.nixlore.dev>
In-Reply-To: <350991@nixpkgs.nixlore.dev>
References: <350991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350991#issuecomment-4348229564
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscode-fhs is presented as the compatibility variant for extensions and agentic editor workflows, but its integrated terminal silently has materially different host semantics from a normal terminal. This breaks FUSE, sudo/pkexec-style flows, and other SUID/capability-mediated tools. The package should document this prominently and ideally provide a first-class host-terminal escape hatch or guidance.

In particular, developing a FUSE filesystem from the integrated terminal fails even though the same command works from a normal host terminal.

This is surprising because `vscode-fhs` is the recommended/easy compatibility path for VS Code extensions with precompiled binaries, but users reasonably expect the integrated terminal to remain equivalent to a normal user shell for host development workflows.

Even this is not sufficient:

```
      buildVscode = args:
        pkgs.buildVscode (args // {
          customizeFHSEnv = fhsArgs: fhsArgs // {
            extraBwrapArgs = (fhsArgs.extraBwrapArgs or []) ++ [
              "--symlink" "/.host-etc/fuse.conf" "/etc/fuse.conf"
            ];
          };
        });
```
