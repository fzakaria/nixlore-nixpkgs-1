From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap: Duplicate attributeType for memberOf
Date: Mon, 30 Sep 2024 23:11:04 +0000
Message-ID: <345610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345610
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempting to configure new server using instructions from https://nixos.wiki/wiki/OpenLDAP under "Setting up a server with SSL certs via ACME"


### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup server using instructions from https://nixos.wiki/wiki/OpenLDAP under "Setting up a server with SSL certs via ACME"
2. Try to start server.
3. Server generates error.

### Expected behavior
Server should start without error.

### Screenshots


```
Oct 01 08:33:12 servers2 ijkh6xdv60p7k6b72gdbap2rd9icbmvn-openldap-config[334227]: register_at: AttributeType "( 1.2.840.113556.1.2.102 NAME 'memberOf' DESC 'Group that the entry belongs to' SYNTAX '1.3.6.1.4.1.1466.115.121.1.12' EQUALITY distinguishedNameMatch USAGE dSAOperation NO-USER-MODIFICATION X-ORIGIN 'iPlanet Delegated Administrator' )": Duplicate attributeType, 1.2.840.113556.1.2.102
```

Running the steps by hand from ijkh6xdv60p7k6b72gdbap2rd9icbmvn-openldap-config by hand:

```
[root@servers2:~]# rm -rf /etc/openldap/slapd.d/*

[root@servers2:~]# /nix/store/0jyj87b660j3nrzgcw68qwdvl5qsgj1q-openldap-2.6.8/bin/slapadd -F /etc/openldap/slapd.d -bcn=config -l /nix/store/g4bzckkv8hvwnjmjwx4qqnf3625hnjyx-config.ldif
register_at: AttributeType "( 1.2.840.113556.1.2.102 NAME 'memberOf' DESC 'Group that the entry belongs to' SYNTAX '1.3.6.1.4.1.1466.115.121.1.12' EQUALITY distinguishedNameMatch USAGE dSAOperation NO-USER-MODIFICATION X-ORIGIN 'iPlanet Delegated Administrator' )": Duplicate attributeType, 1.2.840.113556.1.2.102
Closing DB...
```

### Additional context

I am not using any modules. I am not attempting to load the memberof module or plugin. I do not see any reference to memberof in my config or referenced schemas.


### Notify maintainers

@kwohlfahrt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@servers2:~]# nix-shell -p nix-info --run "nix-info -m"
these 16 paths will be fetched (52.98 MiB download, 240.76 MiB unpacked):
  /nix/store/si9c1ncjikjq2hl5m8i6dzrfznmsz7g5-binutils-wrapper-2.41
  /nix/store/sf915hs92m1vksvh1dhf41klq3ch0s1l-expand-response-params
  /nix/store/vqhj138xim73r80qcsc546crm4y80ca2-file-5.45
  /nix/store/6g5fhxv0bdm7236ixdwq1izzawbc7grm-gcc-13.2.0
  /nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0
  /nix/store/bl5b4ywrn1ls6fwc0cvsvwmr9hynr3gk-glibc-2.39-52-dev
  /nix/store/xfh4j4c5wamcrwx5bs8j1kyizfydhi63-gmp-6.3.0
  /nix/store/ym3bq1r8vznaqdh5b9id1i5l31r0lcdl-gnu-config-2024-01-01
  /nix/store/mywvjmd80bayzbi161nly2vfpikyc47h-gnumake-4.4.1
  /nix/store/awrkal6m7q6gfbc520hm4x368q3pdhq5-isl-0.20
  /nix/store/gfimjj2xnfprl5vd6da4qq8vk67achgq-libmpc-1.3.1
  /nix/store/d7vji37yjnbji14m4waa5rn35f10jzya-linux-headers-6.7
  /nix/store/bgqcqnzr7b2bf5j30rvdi4dyqivabi5w-mpfr-4.2.1
  /nix/store/6wf8zxqql7gmmi96k6swmm0pvqp13gi8-patchelf-0.15.0
  /nix/store/479jddljb3spih04qb01qlyv39qb2zn9-stdenv-linux
  /nix/store/vdbrzhl533lr4xn4f48f2c50hymbfhfh-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/ym3bq1r8vznaqdh5b9id1i5l31r0lcdl-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/sf915hs92m1vksvh1dhf41klq3ch0s1l-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/d7vji37yjnbji14m4waa5rn35f10jzya-linux-headers-6.7' from 'https://cache.nixos.org'...
copying path '/nix/store/vqhj138xim73r80qcsc546crm4y80ca2-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/6wf8zxqql7gmmi96k6swmm0pvqp13gi8-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mywvjmd80bayzbi161nly2vfpikyc47h-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xfh4j4c5wamcrwx5bs8j1kyizfydhi63-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vdbrzhl533lr4xn4f48f2c50hymbfhfh-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/bl5b4ywrn1ls6fwc0cvsvwmr9hynr3gk-glibc-2.39-52-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/awrkal6m7q6gfbc520hm4x368q3pdhq5-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/bgqcqnzr7b2bf5j30rvdi4dyqivabi5w-mpfr-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gfimjj2xnfprl5vd6da4qq8vk67achgq-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/si9c1ncjikjq2hl5m8i6dzrfznmsz7g5-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/6g5fhxv0bdm7236ixdwq1izzawbc7grm-gcc-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/479jddljb3spih04qb01qlyv39qb2zn9-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.20240920.944b2ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/mvz96grv31nxq69ldw5a5pn2qh1s6ca6-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345610
