From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.fileset.trace` should show whether directories include files by default
Date: Tue, 21 Nov 2023 06:12:24 +0000
Message-ID: <268878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`lib.fileset.trace` should show whether directories include files by default.

Here's an example:

```
$ mkdir d d/d
$ touch f d/f d/d/f

$ nix repl -f channel:nixos-unstable
[...]

nix-repl> :a lib.fileset                                
Added 11 variables.

nix-repl> trace (difference ./. (difference ./d ./d/d))
trace: /home/tweagysil/test/x
trace: - d
trace:   - d (all files in directory)
trace: - f (regular)
```

The trace should instead be something like this:

```
trace: /home/tweagysil/test/x (includes files by default)
trace: - d (excludes files by default)
trace:   - d (all files in directory, includes files by default)
trace: - f (regular)
```

This is totally doable, just requires a bunch of time and might make everything slower (not just the tracing). So I'm not sure if this is worth having. For now just writing this down to track it.

This issue is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268878
