From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Mon, 28 Jul 2025 13:23:55 +0000
Message-ID: <412324.c3127229802@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3127229802
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre I am running into an issue with distrobox from master where after a reboot on nixos i cannot enter a previously created container , with the following error: 

`❯ distrobox enter test
Starting container...                            [ OK ]
Installing basic packages...                     [ OK ]
Setting up devpts mounts...                      [ OK ]
Setting up read-only mounts...                   [ OK ]
Setting up read-write mounts...                  [ OK ]
Setting up host's sockets integration...         [ OK ]
Integrating host's themes, icons, fonts...       [ OK ]
Setting up distrobox profile...                  [ OK ]
Setting up sudo...                               [ OK ]
Setting up user's group list...                  [ OK ]
Setting up init system...                        [ OK ]
Firing up init system...                         [ OK ]

Container Setup Complete!
su: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE`

this error occurs with the above distrobox which uses archlinux:latest image and was not created with any special glibc flags, which is concerning because this could mean that the glibc distrobox issue could potentially affect any container with distrobox and nvidia CDI, not just rocky linux.

I do not know if this would be needed to reproduce, but notably after trying to stop a rocky linux distrobox created with "--additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all"", hanging, and then forced restart, this error started appearing for all distroboxes.

Edit: I rebooted again and this issue now appears for all previously created distrobox images, without exception. All new distrobox containers created without the LD_LIBRARY_PATH flag also have the same error, and all containers with the flag still fail with this error after system reboot.

'❯ LD_LIBRARY_PATH="" distrobox enter test
 Error: could not start entrypoint.
/bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
/bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE'
