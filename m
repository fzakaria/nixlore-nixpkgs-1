From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build anything from nixos-unstable if 'src' is a directory
Date: Sat, 06 Apr 2024 12:31:57 +0000
Message-ID: <302046.c2041070081@nixpkgs.nixlore.dev>
In-Reply-To: <302046@nixpkgs.nixlore.dev>
References: <302046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302046#issuecomment-2041070081
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure the Nix sandbox has an effect in this case. If I run this outside of the sandbox:
```bash
nix shell 'nixpkgs/nixos-unstable#coreutils'

cp -pr -- /nix/store/<any-path> foo
# -> cp: setting permissions for 'foo': Invalid argument
```
which arguably may be an even bigger problem than not being able to build packages.

Another example:
```bash
nix shell 'nixpkgs/nixos-unstable#coreutils'

mkdir foo
chmod 400 foo
cp -pr foo bar
# -> cp: setting permissions for 'bar': Invalid argument
```
