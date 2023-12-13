From: "leg7" <leg7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: appimage-run fails to run any appimage
Date: Wed, 13 Dec 2023 17:41:21 +0000
Message-ID: <269721.c1854433724@nixpkgs.nixlore.dev>
In-Reply-To: <269721@nixpkgs.nixlore.dev>
References: <269721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269721#issuecomment-1854433724
X-GitHub-Login: leg7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg I've checked to contents of appimage-run and could not find any instances of `chrootenv`. Probably because of some system settings I have enabled.
Here's the output.
```shell
[I] ~ $ cat $(command -v appimage-run)
            
#!/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash
ignored=(/nix /dev /proc /etc)
ro_mounts=()
symlinks=()
etc_ignored=()
for i in /nix/store/bcyir8pj2bddq74aijmqq45xgbsr28q0-appimage-run-fhs/*; do
  path="/${i##*/}"
  if [[ $path == '/etc' ]]; then
    :
  elif [[ -L $i ]]; then
    symlinks+=(--symlink "$(/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/readlink "$i")" "$path")
    ignored+=("$path")
  else
    ro_mounts+=(--ro-bind "$i" "$path")
    ignored+=("$path")
  fi
done

if [[ -d /nix/store/bcyir8pj2bddq74aijmqq45xgbsr28q0-appimage-run-fhs/etc ]]; then
  for i in /nix/store/bcyir8pj2bddq74aijmqq45xgbsr28q0-appimage-run-fhs/etc/*; do
    path="/${i##*/}"
    # NOTE: we're binding /etc/fonts and /etc/ssl/certs from the host so we
    # don't want to override it with a path from the FHS environment.
    if [[ $path == '/fonts' || $path == '/ssl' ]]; then
      continue
    fi
    ro_mounts+=(--ro-bind "$i" "/etc$path")
    etc_ignored+=("/etc$path")
  done
fi

for i in '/etc/static' '/etc/nix' '/etc/shells' '/etc/bashrc' '/etc/zshenv' '/etc/zshrc' '/etc/zinputrc' '/etc/zprofile' '/etc/passwd' '/etc/group' '/etc/shadow' '/etc/hosts' '/etc/resolv.conf' '/etc/nsswitch.conf' '/etc/profiles' '/etc/login.defs' '/etc/sudoers' '/etc/sudoers.d' '/etc/localtime' '/etc/zoneinfo' '/etc/machine-id' '/etc/os-release' '/etc/pam.d' '/etc/fonts' '/etc/alsa' '/etc/asound.conf' '/etc/ssl/certs' '/etc/ca-certificates' '/etc/pki'; do
  if [[ "${etc_ignored[@]}" =~ "$i" ]]; then
    continue
  fi
  if [[ -L $i ]]; then
    symlinks+=(--symlink "$(/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/readlink "$i")" "$i")
  else
    ro_mounts+=(--ro-bind-try "$i" "$i")
  fi
done

declare -a auto_mounts
# loop through all directories in the root
for dir in /*; do
  # if it is a directory and it is not ignored
  if [[ -d "$dir" ]] && [[ ! "${ignored[@]}" =~ "$dir" ]]; then
    # add it to the mount list
    auto_mounts+=(--bind "$dir" "$dir")
  fi
done

declare -a x11_args
# Always mount a tmpfs on /tmp/.X11-unix
# Rationale: https://github.com/flatpak/flatpak/blob/be2de97e862e5ca223da40a895e54e7bf24dbfb9/common/flatpak-run.c#L277
x11_args+=(--tmpfs /tmp/.X11-unix)

# Try to guess X socket path. This doesn't cover _everything_, but it covers some things.
if [[ "$DISPLAY" == :* ]]; then
  display_nr=${DISPLAY#?}
  local_socket=/tmp/.X11-unix/X$display_nr
  x11_args+=(--ro-bind-try "$local_socket" "$local_socket")
fi

cmd=(
  /nix/store/xkl370pyh843b6ymd81622cs38js2y1y-bubblewrap-0.8.0/bin/bwrap
  --dev-bind /dev /dev
  --proc /proc
  --chdir "$(pwd)"
  
  
  
  
  
  
  --die-with-parent
  --ro-bind /nix /nix
  # Our glibc will look for the cache in its own path in `/nix/store`.
  # As such, we need a cache to exist there, because pressure-vessel
  # depends on the existence of an ld cache. However, adding one
  # globally proved to be a bad idea (see #100655), the solution we
  # settled on being mounting one via bwrap.
  # Also, the cache needs to go to both 32 and 64 bit glibcs, for games
  # of both architectures to work.
  --tmpfs /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/etc \
  --symlink /etc/ld.so.conf /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/etc/ld.so.conf \
  --symlink /etc/ld.so.cache /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/etc/ld.so.cache \
  --ro-bind /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/etc/rpc /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/etc/rpc \
  --remount-ro /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/etc \
  --tmpfs /nix/store/nmimzmfi0ccr9cha4vgl0mgsbdzzibhj-glibc-2.38-27/etc \
  --symlink /etc/ld.so.conf /nix/store/nmimzmfi0ccr9cha4vgl0mgsbdzzibhj-glibc-2.38-27/etc/ld.so.conf \
  --symlink /etc/ld.so.cache /nix/store/nmimzmfi0ccr9cha4vgl0mgsbdzzibhj-glibc-2.38-27/etc/ld.so.cache \
  --ro-bind /nix/store/nmimzmfi0ccr9cha4vgl0mgsbdzzibhj-glibc-2.38-27/etc/rpc /nix/store/nmimzmfi0ccr9cha4vgl0mgsbdzzibhj-glibc-2.38-27/etc/rpc \
  --remount-ro /nix/store/nmimzmfi0ccr9cha4vgl0mgsbdzzibhj-glibc-2.38-27/etc \
  "${ro_mounts[@]}"
  "${symlinks[@]}"
  "${auto_mounts[@]}"
  "${x11_args[@]}"
  
  /nix/store/i94wwm46jw9xhwbjmvnq0zd9n18a2if6-appimage-run-init "$@"
)
exec "${cmd[@]}"
```
I'm 99% sure this line is the culprit near the end of the program `--ro-bind /nix /nix`.
My system uses impermanence so I have it setup to forget everything except for /nix on every poweroff.

```
[N] ~ $ tree -L 1 /nix                                                                                    
/nix
├── persistent
├── store
└── var

4 directories, 0 files
```

Naturally then I save the files I want to persist between reboots in /nix/persistent and let impermanence bind mount my state in /nix/persistent to the right places as you can see in my flake [here](https://github.com/leg7/flake/blob/0ab47b361bf1ff313b84626a42210a27fd698fc1/computers/modules/systems/base.nix#L9C1-L9C1).

I think to fix this issue I would have to replace `--ro-bind /nix /nix` by something like `--ro-bind /nix/store /nix/store; --ro-bind /nix/var /nix/var`.
I'm not sure how to test these changes on my system though so If you could point me to ressources explaining that or tell me what to do that would be greatly appreciated.
