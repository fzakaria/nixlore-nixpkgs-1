From: "0x7067" <0x7067@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify doesn't open after upgrade
Date: Wed, 13 Mar 2024 18:25:30 +0000
Message-ID: <295670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295670
X-GitHub-Login: 0x7067
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have automatic upgrades setup in my nix config file and after today's update Spotify doesn't open anymore

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade all your packages to today's date (on nixpkgs unstable)
2. Launch Spotify

### Expected behavior
Spotify should open

### Additional context
When launched via terminal I get this message and nothing else happens:

```
/etc/profiles/per-user/pedro/bin/spotify: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /etc/profiles/per-user/pedro/bin/spotify)
/nix/store/ki7nn8j53xjhq1bjx6hgclaf3n8yqbbh-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/ki7nn8j53xjhq1bjx6hgclaf3n8yqbbh-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/nix/store/ki7nn8j53xjhq1bjx6hgclaf3n8yqbbh-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/ki7nn8j53xjhq1bjx6hgclaf3n8yqbbh-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 4 paths will be fetched (0.03 MiB download, 0.17 MiB unpacked):
  /nix/store/7hhd9smnjspppk4k6n47bkw64fdbgbrz-binutils-wrapper-2.41
  /nix/store/8vn7gbnnflrd8cvjwp564n0pm9v9xxdn-expand-response-params
  /nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0
  /nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux
copying path '/nix/store/8vn7gbnnflrd8cvjwp564n0pm9v9xxdn-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/7hhd9smnjspppk4k6n47bkw64fdbgbrz-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/nra828scc8qs92b9pxra5csqzffb6hpl-source`
```

---

I've found this [other issue](https://github.com/NixOS/nixpkgs/issues/39208) and tried overriding curl to enable gnutls support with:

```console
(curl.override {
        gnutlsSupport = true;
        opensslSupport = false;
      })
```

I've temporarily solved the issue by booting an older generation and turning off automatic upgrade

Any ideas?

Thanks in advance

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295670
