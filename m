From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Castopod setup script fails
Date: Fri, 06 Sep 2024 09:11:14 +0000
Message-ID: <340034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340034
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I added this to my `configuration.nix`:
    
      services.castopod = {
        enable = true;
        localDomain = "radio.example.net";
        database.passwordFile = "/etc/nixos/secrets/castopod-dbpassword.txt";
      };

When I run `nixos-rebuild switch`, I get this error:

        these 7 derivations will be built:
          /nix/store/2jfn02lg84r85l5gcynq4lb31djhjgwr-man-cache.drv
          /nix/store/0mizb6sqfpq4rmmizhy1j24fcpxb8j1g-etc-man_db.conf.drv
          /nix/store/jil0sw1icspnfxgp0imc7d4f17cx7xd1-unit-script-castopod-setup-start.drv
          /nix/store/jli6ix64hn7d47j3np0zs6h14zhjlwbl-unit-castopod-setup.service.drv
          /nix/store/hrjhs12hlmw5gvf64srwc28vi4bmn0j5-system-units.drv
          /nix/store/hd25k8y8gkj4981skwmmrzl68dsa2qhp-etc.drv
          /nix/store/mw99cxyspxwjjbf87vsj95y3nragwyzv-nixos-system-ensbo-24.05.4689.671258f6979f.drv
        building '/nix/store/jil0sw1icspnfxgp0imc7d4f17cx7xd1-unit-script-castopod-setup-start.drv'...
        building '/nix/store/2jfn02lg84r85l5gcynq4lb31djhjgwr-man-cache.drv'...
        /nix/store/2h82q6jydwdkl5mj164dfraai2bj5ffm-unit-script-castopod-setup-start/bin/castopod-setup-start: line 39: unexpected EOF while looking for matching `)'
        error: builder for '/nix/store/jil0sw1icspnfxgp0imc7d4f17cx7xd1-unit-script-castopod-setup-start.drv' failed with exit code 2
        error: 1 dependencies of derivation '/nix/store/jli6ix64hn7d47j3np0zs6h14zhjlwbl-unit-castopod-setup.service.drv' failed to build
        error: 1 dependencies of derivation '/nix/store/hrjhs12hlmw5gvf64srwc28vi4bmn0j5-system-units.drv' failed to build
        error: 1 dependencies of derivation '/nix/store/hd25k8y8gkj4981skwmmrzl68dsa2qhp-etc.drv' failed to build
        error: 1 dependencies of derivation '/nix/store/mw99cxyspxwjjbf87vsj95y3nragwyzv-nixos-system-ensbo-24.05.4689.671258f6979f.drv' failed to build

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Castopod module in NixOS configuration
2. Try to activate system configuration
3. See `castopod-setup-start` fail

### Expected behavior

I expect Castopod to be setup and to start serving on the specified domain, as described [in the manual](https://nixos.org/manual/nixos/stable/#module-services-castopod).

### Notify maintainers

@AleXoundOS 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.4689.671258f6979f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05-small"`
 - channels(jboy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340034
