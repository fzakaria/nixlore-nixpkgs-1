From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cifs-utils: add optional dependencies
Date: Sat, 22 Feb 2025 16:20:37 +0000
Message-ID: <352406.c2676289121@nixpkgs.nixlore.dev>
In-Reply-To: <352406@nixpkgs.nixlore.dev>
References: <352406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352406#issuecomment-2676289121
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 ,

I think this change caused a regression, though the situation in which it manifests is a little obscure, so I'm not sure if it's worth filing an issue.

It's useful to be able to set up unprivileged CIFS mounts. I.e. this is a mount which is declared in fstab with the `user` option, so users can mount or unmount a CIFS share without requiring root privileges.

This works on Arch Linux but did not work on NixOS. I discovered that this was because on NixOS, `mount.cifs` does not have a setuid wrapper, whereas on Arch Linux, `/usr/bin/mount.cifs` has the setuid bit. So, I added

```nix
    security.wrappers."mount.cifs" = {
      program = "mount.cifs";
      source = "${lib.getBin pkgs.cifs-utils}/bin/mount.cifs";
      owner = "root";
      group = "root";
      setuid = true;
    };
```

and it worked on NixOS too.

However, this commit caused it to stop working again. It looks like providing the `setcap` dependency causes `mount.cifs` to drop capabilities right away so it can't even read any file that's specified in the `credentials` parameter.

I'm not sure what's going on there, but it might be an upstream bug with `setcap` integration if it's dropping privileges before reading the `credentials` file. It doesn't work with either a root-readable or current-user-readable file. I'm not sure if unprivileged mounting is even supported by upstream, though if they support it, then it might just be a bug with the `setcap` integration.

Perhaps you're more familiar with this situation and know of a more proper way to do unprivileged CIFS mounts on NixOS?
