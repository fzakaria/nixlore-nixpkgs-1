From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.3 -> 9.4
Date: Thu, 04 Apr 2024 16:17:26 +0000
Message-ID: <264215.c2037645558@nixpkgs.nixlore.dev>
In-Reply-To: <264215@nixpkgs.nixlore.dev>
References: <264215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264215#issuecomment-2037645558
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting some errors with coreutils 9.4 when using `stdenv.mkDerivation` with `src = ./some/local/dir`, during `unpackPhase`.

```bash
# With 9.3 (tried it manually outside the Nix sandbox)
/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin/cp -pr --reflink=auto -- /nix/store/...-vim vim
# Success!

# With 9.4 (tried both inside and outside the Nix sandbox)
/nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin/cp -pr --reflink=auto -- /nix/store/...-vim vim
# Error:
# /nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin/cp: setting permissions for 'vim': Invalid argument
```

Can anyone confirm? I tried it on an ext4 filesystem.
