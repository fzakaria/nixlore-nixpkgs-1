From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Tue, 23 Jan 2024 19:33:50 +0000
Message-ID: <275705.c1906791702@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1906791702
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding the state of the directories when running the above without the chowns in 23.11. Note that the CI user doesn't even wind up owning its home directory created by `useradd`. The user does exist, and I can `chown` things interactively in this bash shell as root. However, we don't run the container as root during the CI build for a few reasons, including that it needs to run postgres, which won't run as root.

```
❯ docker run --rm -it replication:latest /bin/bash
bash-5.2# ls -l /home
total 4
drwxr-xr-x 2 root root 4096 Jan  1  1980 ci
bash-5.2# ls -l /
total 44
drwxr-xr-x   2 root root 4096 Jan  1  1980 bin
drwxr-xr-x   2 root root 4096 Jan  1  1980 cargo
drwxr-xr-x   5 root root  360 Jan 23 19:30 dev
drwxr-xr-x   1 root root 4096 Jan 23 19:30 etc
drwxr-xr-x   3 root root 4096 Jan  1  1980 home
drwxr-xr-x   4 root root 4096 Jan  1  1980 lib
lrwxrwxrwx   1 root root    3 Jan  1  1980 lib64 -> lib
drwxr-xr-x   3 root root 4096 Jan  1  1980 libexec
drwxr-xr-x   1 root root 4096 Jan  1  1980 nix
dr-xr-xr-x 420 root root    0 Jan 23 19:30 proc
lrwxrwxrwx   1 root root    3 Jan  1  1980 sbin -> bin
drwxr-xr-x   5 root root 4096 Jan  1  1980 share
drwxr-xr-x   2 root root 4096 Jan  1  1980 src
dr-xr-xr-x  13 root root    0 Jan 23 19:30 sys
drwxr-xr-x   2 root root 4096 Jan  1  1980 tmp
drwxr-xr-x   3 root root 4096 Jan  1  1980 usr

bash-5.2# cat /etc/passwd
root:x:0:0::/root:/nix/store/7dpxg7ki7g8ynkdwcqf493p2x8divb4i-bash-5.2-p15/bin/bash
nixbld1:x:999:999:Nix build user 1:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld2:x:998:999:Nix build user 2:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld3:x:997:999:Nix build user 3:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld4:x:996:999:Nix build user 4:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld5:x:995:999:Nix build user 5:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld6:x:994:999:Nix build user 6:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld7:x:993:999:Nix build user 7:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld8:x:992:999:Nix build user 8:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld9:x:991:999:Nix build user 9:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
nixbld10:x:990:999:Nix build user 10:/var/empty:/nix/store/8d4v7wcr31xh2zh6kcyxnd94r0n8byy6-shadow-4.14.2/bin/nologin
ci:x:1001:1001:ci user:/home/ci:/bin/bash
```
