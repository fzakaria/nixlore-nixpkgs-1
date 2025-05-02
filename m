From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Fri, 02 May 2025 17:01:25 +0000
Message-ID: <387337.c2847693292@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2847693292
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact same package is present in the lockfile two times, but via a slightly different `source` value.

`git+https://github.com/pop-os/libcosmic//?rev=e838616#e838616813470aa6a108ede07ab8e6050b68a5a6`
`git+https://github.com/pop-os/libcosmic/#e838616813470aa6a108ede07ab8e6050b68a5a6`

We could:
 1. have special handling for git deps:
 don't do the copying step if the `(pname, version, git_rev_sha`) tuple has already been copied.
 2. actually make the two different sources use different directories
 (maybe via enumeration: `source-git-0`, `source-git-1`, `source-git-2`)

> quickly looking into how to resolve this I think it would be good idea to enumerate `cargo_lock_toml["package"]` in [line 224](https://github.com/NixOS/nixpkgs/pull/387337/files#diff-77d6ed0c1e97de400495829ad6c81d6da127ff83ff09d6d14ec9f887f46d4c67R244) and use index to generate subdirectories names

AFAIK we only have the luxury of overriding entire sources and not packages themselves.
It would be pretty cool if we could have one directory for each package, (probably via enumeration).
(We *might* be able to do this by editing the lockfile but I do not want to tread those waters if possible)

---

IMO the second option seems like a more general solution, that could eventually also support multiple registries via: `source-registry-0` `source-registry-1`

(We could also just not have the directory names contain source-type: `source-0`, `source-1` etc.)
