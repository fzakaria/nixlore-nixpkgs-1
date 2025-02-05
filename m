From: "ScharadaValcta" <ScharadaValcta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AdGuardHome: rewrites doesnt get written in the AdGuardHome.yaml
Date: Wed, 05 Feb 2025 15:52:42 +0000
Message-ID: <379646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379646
X-GitHub-Login: ScharadaValcta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

i think there is a problem with adguard
i am having some dns rewrites and they work fine
but if i add a new one
and rebuild switch
die AdGuardHome.yaml stays the same
and doesnt update
i dont know wenn this happend
i am on unstable
this is the current version
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/adguardhome.nix
it just dont generate it fully new

If i move the AdGuardHome.yaml and then run a rebuild switch
rewrites are empty

### Steps to reproduce
```
services.adguardhome = {
    enable = true;
    port = 80;
    settings = {
      dataDir = "/var/lib/adguardhome";
      logDir = "/var/log/adguardhome";
      listenHost = "0.0.0.0";
      #http.address = "127.0.0.1:80";
      #bind_port = 80;
      dns = {
        upstream_dns = [
          "9.9.9.9" #dns.quad9.net
          "149.112.112.112" #dns.quad9.net
        ];
        rewrites = [
          { domain = "adguard.local"; answer = "10.76.15.11";}
          { domain = "media-server.local"; answer = "10.76.15.210";}
          { domain = "paperless.local"; answer = "10.76.15.210";}
          { domain = "audiobookshelf.local"; answer = "10.76.15.210";}
          { domain = "jellyfin.local"; answer = "10.76.15.210";}
          { domain = "tandoor.local"; answer = "10.76.15.210";}
          { domain = "arm.local"; answer = "10.76.15.210";}
          #{ domain = "nextcloud.local"; answer = "10.76.15.210";}
          #gpodder.net
        ];
      };
      #filtering = {
      #  protection_enabled = true;
      #  filtering_enabled = true;
      #  parental_enabled = false;
      #  safe_search.enabled = false;
      #};
      filters = map(url: { enabled = true; url = url; }) [
        "https://raw.githubusercontent.com/ScharadaValcta/ad-guard-list/refs/heads/main/app-adds.txt" #my own list
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_3.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_4.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_5.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_6.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_7.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_8.txt"
      ];
    };
  };
```
### Expected behaviour

adding the rewrites into the yaml

### Screenshots

_No response_

### Relevant log output
```console
difference between generated and right yaml

<   bootstrap_dns: []
---
>   bootstrap_dns:
>     - 9.9.9.10
>     - 149.112.112.10
>     - 2620:fe::10
>     - 2620:fe::fe:10
33c37,40
<   blocked_hosts: []
---
>   blocked_hosts:
>     - version.bind
>     - id.server
>     - hostname.bind
340c347,356
< user_rules: []
---
> user_rules:
>   - '@@||mwes.prod.platform.ext.mobilityware.com^$important'
>   - '@@||api.prod.mwx.ext.mobilityware.com^$important'
>   - '@@||freecell.prod.cardsuite.ext.mobilityware.com^$important'
>   - '@@||settings-win.data.microsoft.com^$important'
>   - '@@||events.gfe.nvidia.com^$important'
>   - '||suggestqueries.google.com^$important'
>   - '||redirector.googlevideo.com^$important'
>   - '||www.googleadservices.com^$important'
>   - ""
378,379c394,410
<   rewrites: []
<   safe_fs_patterns: []
---
>   rewrites:
>     - domain: adguard.local
>       answer: 10.76.15.11
>     - domain: media-server.local
>       answer: 10.76.15.210
>     - domain: paperless.local
>       answer: 10.76.15.210
>     - domain: audiobookshelf.local
>       answer: 10.76.15.210
>     - domain: jellyfin.local
>       answer: 10.76.15.210
>     - domain: tandoor.local
>       answer: 10.76.15.210
>     - domain: arm.local
>       answer: 10.76.15.210
>   safe_fs_patterns:
>     - /nix/store/nrjggnqw97747rmhp1akn9gjjv20vl8b-adguardhome-0.107.55/bin/data/userfilters/*
```
### Additional context

if i deploy this on a clean new install and not all are getting created
if i edit it such as remove the # in front of the nextcloud.local line
and redeploy it is missing in the AdGuardHome.yaml

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@numkem @lagocq @rhoriguchi

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379646
