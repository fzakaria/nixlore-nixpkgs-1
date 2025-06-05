From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests/fscrypt: f2fs auxiliary mount test
Date: Thu, 05 Jun 2025 04:53:53 +0000
Message-ID: <414045.rc2127949306@nixpkgs.nixlore.dev>
In-Reply-To: <414045.rc2127730745@nixpkgs.nixlore.dev>
References: <414045@nixpkgs.nixlore.dev> <414045.rc2127730745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414045#discussion_r2127949306
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fscrypt.nix b/nixos/tests/fscrypt.nix
> @@ -6,47 +6,81 @@
> [...]
> -  testScript = ''
> -    def login_as_alice():
> -        machine.wait_until_tty_matches("1", "login: ")
> -        machine.send_chars("alice\n")
> -        machine.wait_until_tty_matches("1", "Password: ")
> -        machine.send_chars("foobar\n")
> -        machine.wait_until_tty_matches("1", "alice\@machine")
> +  testScript = # python

@Prince213 I don’t think it should be removed. This is a hint to human readers & text editors to switch to a nested syntax highlighter which aids in editing[^1]. This Python pattern exists in a number of files already—especially in tests.

```sh-session
$ rg -l --multiline "# python\n\s*''" .
./nixos/tests/cross-seed.nix
./nixos/tests/slimserver.nix
./nixos/tests/systemd-initrd-simple.nix
./nixos/tests/nixos-rebuild-install-bootloader.nix
./nixos/tests/sudo-rs.nix
./nixos/tests/rtorrent.nix
./nixos/tests/incus/incus-tests.nix
./nixos/tests/stalwart-mail.nix
./nixos/tests/appliance-repart-image-verity-store.nix
./nixos/tests/k3s/auto-deploy-charts.nix
./nixos/tests/k3s/multi-node.nix
./nixos/tests/taler/tests/basic.nix
./nixos/tests/taler/common/scripts.nix
./nixos/tests/turn-rs.nix
./nixos/tests/opentelemetry-collector.nix
./nixos/tests/nixos-rebuild-target-host.nix
./nixos/tests/openvswitch.nix
./nixos/tests/restart-by-activation-script.nix
./nixos/tests/step-ca.nix
./nixos/tests/matter-server.nix
./nixos/tests/switch-test.nix
./nixos/tests/rke2/multi-node.nix
./nixos/tests/rke2/single-node.nix
./nixos/tests/web-servers/h2o/tls-recommendations.nix
./nixos/tests/web-servers/h2o/basic.nix
./nixos/tests/web-servers/h2o/mruby.nix
./nixos/tests/flood.nix
./nixos/tests/atticd.nix
./nixos/tests/web-apps/movim/prosody-nginx.nix
./nixos/tests/web-apps/movim/ejabberd-h2o.nix
./nixos/tests/wstunnel.nix
./nixos/tests/activation/etc-overlay-immutable.nix
./nixos/tests/syncthing-no-settings.nix
./nixos/tests/sx.nix
./nixos/tests/activation/etc-overlay-mutable.nix
./nixos/tests/dependency-track.nix
./nixos/tests/nixos-rebuild-specialisations.nix
./pkgs/applications/editors/vim/plugins/overrides.nix
```

Including a few other languages, we get a higher count…

```sh-session
$ rg -l --multiline "# (bash|javascript|js|json|nix|nginx|perl|pl|py|python|rb|ruby|rst|sh|toml|xml|yaml)\n\s*''" . | wc -l
56
```

& a sample screenshot from my text editor before:

![20250608_14h24m13s_grim](https://github.com/user-attachments/assets/762c1c83-a1b6-471e-848e-cd0813352bed)

after:

![20250608_14h23m20s_grim](https://github.com/user-attachments/assets/9bd895ad-f1c0-429e-95dd-1a5798a47b64)

The latter being much easier to read & modify. & Even if I didn’t have the nested syntax, would at least let me know that this is Python code as the plaintext shows me nothing. I don’t think it is reasonable for everyone to recognize every syntax of everything.

[^1]: prior to `nixfmt-rfc-style` you could put `/* python */ ''` on a single line, but the new enforced formatter doesn’t allow this—turning it into a newline + indenting the whole block making for a undesirable diff with the change in whitespace (but I was never a fan of `nixfmt`’s output)
