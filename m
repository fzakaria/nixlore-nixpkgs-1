From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homepage-dashboard: Failed to update prerender cache
Date: Sat, 20 Jul 2024 09:09:40 +0000
Message-ID: <328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328621
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug


### Steps To Reproduce
Steps to reproduce the behavior:
1. Use and configure `services.homepage-dashboard`, with:

```nix
services.homepage-dashboard = {
    enable = true;
    
    environmentFile = let
      file = pkgs.writeText "homepage-dashboard-env" ''
        LOG_LEVEL=debug
      '';
    in "${file}";

    # more if you like
};
```

3. Rebuild
4. Observe logs: `journalctl -eu homepage-dashboard`:

```
Jul 20 11:01:25 homepage-matthias homepage[150]: [2024-07-20T09:01:25.994Z] warn: Failed to update prerender cache for /en [Error: EROFS: read-only file system, open '/nix/store/9c74gwiq9w550jg7i2csv6ybxx41m94f-homepage-dashboard-0.8.13/share/homepage/.next/server/pages/en.html'] {
Jul 20 11:01:25 homepage-matthias homepage[150]:   errno: -30,
Jul 20 11:01:25 homepage-matthias homepage[150]:   code: 'EROFS',
Jul 20 11:01:25 homepage-matthias homepage[150]:   syscall: 'open',
Jul 20 11:01:25 homepage-matthias homepage[150]:   path: '/nix/store/9c74gwiq9w550jg7i2csv6ybxx41m94f-homepage-dashboard-0.8.13/share/homepage/.next/server/pages/en.html'
Jul 20 11:01:25 homepage-matthias homepage[150]: }
```

I am not sure whether this means that the service is unavailable, as the page opens as expected... but my configured `adguard` widget does not work although adguard is reachable from the `homepage-dashboard` instance...


### Notify maintainers

@jnsgruk 

---

Possibly related: https://github.com/NixOS/nixpkgs/issues/297168

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328621
