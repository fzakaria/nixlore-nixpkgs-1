From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 11 Jun 2025 03:16:55 +0000
Message-ID: <406725.rc2139114410@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2139114410
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    # use path <<openvpnPatch>>/bin/openvpn instead of /usr/lib/nordvpn/openvpn
> +    old_ovpn_path='filepath.Join(internal.AppDataPathStatic, "openvpn")'
> +    new_ovpn_path=\"${patchedPkgs.openvpn}/bin/openvpn\"
> +    sed -i "s|$old_ovpn_path|$new_ovpn_path|" daemon/vpn/openvpn/config.go
> +
> +    # fix missing include in a broken module preventing cgo compilation
> +    chmod +w vendor/github.com/jbowtie/gokogiri/xpath/

Could you double check this? I encountered permission issues when attempting to `nix build .#nordvpn` this locally. Ended up resorting to `chmod -R +w vendor/github.com/jbowtie/gokogiri/xpath` to get the build to work for the first time before reverting the change.

```shell
$ sudo nixos-rebuild switch --flake .#myhost
building the system configuration...
error: builder for '/nix/store/ljb1y2hxq4k5wimapx3mwim1nrfqvcfb-nordvpn-3.20.2-go-modules.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g7gr59kdkh2sc9pmyk4hrpmclf22hjs3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > chmod: cannot access 'vendor/github.com/jbowtie/gokogiri/xpath/': No such file or directory
       For full logs, run:
         nix log /nix/store/ljb1y2hxq4k5wimapx3mwim1nrfqvcfb-nordvpn-3.20.2-go-modules.drv
error: 1 dependencies of derivation '/nix/store/qhw8d34ypy0mvpkajsgdl0cg4av00ksv-nordvpn-3.20.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/96nfcnffp11w15ik2qck5n8psg5ic19q-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fk55s1liwghk8r9p4aw24mqfjr0lkxp6-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v19gm99fwgachlw9xqxvcq17kzndkaf1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2kd9yh14d44ab4f7j4x1vlrakgsl99lw-unit-norduserd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2sbh87p5yagb797q7a6shbn1mjb5dpjz-unit-nordvpnd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6vn8aisq8d99sy7q0mc89bkkjv6wmii3-nixos-system-dox-25.05.20250611.6f25882.drv' failed to build
```
