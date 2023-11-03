From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Fri, 03 Nov 2023 20:15:07 +0000
Message-ID: <265014.c1793040510@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1793040510
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@splack @ehmry Maybe I'm doing it wrong, but the workaround is not working for me. The hash of the overriden rsync is `/nix/store/5ndkb1mvj2m7dnz1jy3rk7nvc482a4dk-rsync-3.2.7/bin/rsync` for me, still getting the same error. The relevant part of that script is:
```nix
                          deploy-flake =

                            let
                              rsync-workaround = pkgs.rsync.overrideAttrs (_: _: {
                                hardeningDisable = [ "fortify" ];
                              });
                            in
                            {

                              deps = [ "check-vars" ];
                              desc = "Deploy flake repository to: ${hostName}";
                              cmds = [
                                ''echo "Deploying flake to: {{.HOSTNAME}}"''
                                ''
                                  source_path={{.LOCAL_FLAKE_SOURCE}}
                                  if test -d "$source_path"; then
                                    source_path=$source_path/
                                  fi
                                  ${rsync-workaround}/bin/rsync \
                                  --verbose \
                                  -e {{.REMOTE_COMMAND}}\ -l\ {{.REMOTE_USER}}\ -T \
                                  -FD \
                                  --checksum \
                                  --times \
                                  --perms \
                                  --recursive \
                                  --links \
                                  --delete-excluded \
                                  --mkpath \
                                  ${optionalString useSudo ''--rsync-path="{{.REMOTE_SUDO_COMMAND}} {{.REMOTE_SUDO_OPTS}} rsync"''} \
                                  $source_path {{.REMOTE_USER}}\@{{.REMOTE_HOST}}:{{.REMOTE_CONFIG_DIR}}
                                ''
                              ];
                            };
```
