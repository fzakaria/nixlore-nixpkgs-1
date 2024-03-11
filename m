From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Mon, 11 Mar 2024 17:38:26 +0000
Message-ID: <294988.c1989048815@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-1989048815
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This format provides a more robust way to override dependent python packages, and also make the dependent `toPythonPackage` overridable.

> calling it an alternative doesn't seem right, isn't `by-name` the preferred way of doing things now?

I also think this should be considered the preferred way, while the current hard-coded one-liners in `all-packages.nix` the obsolete way.

However, we do hope to maintain a consistent overriding interface.

Considering the following scenario:
Let's say that we have `pkgs.youtube-dl` packaged in this format:

```nix
{ python3Packages }:
with python3Packages; toPythonApplication youtube-dl
```

where `python3Packages` is `python311Packages`. If, for some reason, `python3Packages.youtube-dl` breaks, and the maintainers decide to switch to `python310Packages.youtube-dl`, should we add a line in `all-packages.nix` and specify `youtube-dl = callPackage pkgs/by-name/yo/youtube-dl/package.nix { python3Packages = python310Packages; }`, or should we just change the argument from `python3Packages` to `python310Packages`?
