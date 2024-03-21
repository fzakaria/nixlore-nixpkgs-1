From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils: not reproducible
Date: Thu, 21 Mar 2024 12:07:24 +0000
Message-ID: <276433.c2012102867@nixpkgs.nixlore.dev>
In-Reply-To: <276433@nixpkgs.nixlore.dev>
References: <276433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276433#issuecomment-2012102867
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I'm afraid it's still rare on my laptop.

If you want to dig deeper it might be interesting to understand better where in the build process the nondeterminism is introduced. For example, you could add:

```
  postBuild = ''
    echo 'XXXX'
    md5sum mkfs/mkfs.o
    strings mkfs/mkfs.o | grep main.cold
  '';
```
to pkgs/tools/filesystems/jfsutils/default.nix and see if that file is created inconsistently, or is post-processed inconsistently somehow.
