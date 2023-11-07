From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Needlessly difficult to setup a wrapper with a specific argument with programs.firejail.wrappedBinaries
Date: Tue, 07 Nov 2023 07:56:56 +0000
Message-ID: <266014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266014
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When calling `programs.firejail.wrappedBinaries`, it's occasionally the case that we want to pass arguments to the child process. Ordinarily we'd use a wrapper script to do this, e.g.:

```nix
executable = pkgs.writeShellScriptBin ''webcord-wrapper'' ''
  exec ${getBin webcord}/bin/webcord --safe-mode "$@"
'';
```

The problem is, this doesn't actually work. For instance, if you're wrapping `webcord` like above, it will throw an error because the firejail environment _lacks the permissions_ to actually do a shim script.

Because of this, I think it makes sense to add an interface for `childArgs` or somesuch, allowing the caller to set whatever child arguments they want -- inserting them after `${toString opts.executable}`.

@peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266014
