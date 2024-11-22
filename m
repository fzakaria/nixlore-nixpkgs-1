From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Fri, 22 Nov 2024 17:19:54 +0000
Message-ID: <352558.rc1854336693@nixpkgs.nixlore.dev>
In-Reply-To: <352558@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1854336693
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix

I had a look at jimlib.tcl and I noticed various `exec` calls (`xclip`, `curl`, `uname`, `tar`). We have to decide what to do with those. Should we patch them so that they point to store paths, and if so how?

I think we should, and I think something like this is robust enough:

```sh
substituteInPlace jimlib.tcl \
  --replace-fail "exec xclip" "exec ${lib.getExe xclip}" \
  --replace-fail ......
```
