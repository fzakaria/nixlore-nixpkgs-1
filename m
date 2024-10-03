From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreshRSS module hard dependent on Nginx
Date: Thu, 03 Oct 2024 18:28:49 +0000
Message-ID: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With `services.freshrss.virtualHost` set to `null`, an nginx virtual host [isn't created](https://github.com/NixOS/nixpkgs/blob/63d3e6c611c3d42507bbd8d2716fe9950125be1c/nixos/modules/services/web-apps/freshrss.nix#L209), but a phpfpm pool is still created, [expecting an nginx user](https://github.com/NixOS/nixpkgs/blob/63d3e6c611c3d42507bbd8d2716fe9950125be1c/nixos/modules/services/web-apps/freshrss.nix#L242-L243). If you then set `services.freshrss.pool` to anything other than `"freshrss"` (e.g. `""`), the `freshrss-config` service fails with the following log

```
Oct 03 20:24:01 chmura systemd[1]: Starting Set up the state directory for FreshRSS before use...
Oct 03 20:24:01 chmura freshrss-config-start[1555183]: Warning: scandir(/nix/store/4j0pgzgk1w07fqrgjk4bcn5mx4xgrc6a-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/zq0g5j99rd5a12g9s4afnrn4qxj20kzi-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 03 20:24:01 chmura freshrss-config-start[1555183]: Warning: scandir(): (errno 2): No such file or directory in /nix/store/zq0g5j99rd5a12g9s4afnrn4qxj20kzi-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 03 20:24:01 chmura freshrss-config-start[1555183]: FreshRSS deprecation warning: the CLI option(s): base_url, auth_type are deprecated and will be removed in a future release. Use: base-url, auth-type instead
Oct 03 20:24:01 chmura freshrss-config-start[1555183]: Reconfiguring FreshRSS…
Oct 03 20:24:01 chmura freshrss-config-start[1555202]: Warning: scandir(/nix/store/4j0pgzgk1w07fqrgjk4bcn5mx4xgrc6a-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/zq0g5j99rd5a12g9s4afnrn4qxj20kzi-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 03 20:24:01 chmura freshrss-config-start[1555202]: Warning: scandir(): (errno 2): No such file or directory in /nix/store/zq0g5j99rd5a12g9s4afnrn4qxj20kzi-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 03 20:24:01 chmura freshrss-config-start[1555202]: FreshRSS error: user not found: admin
Oct 03 20:24:01 chmura systemd[1]: freshrss-config.service: Main process exited, code=exited, status=1/FAILURE
Oct 03 20:24:01 chmura systemd[1]: freshrss-config.service: Failed with result 'exit-code'.
Oct 03 20:24:01 chmura systemd[1]: Failed to start Set up the state directory for FreshRSS before use.
```

There's also no `port` option making it pretty hard to set up any reverse proxy with this service.

### Steps to reproduce

```
services.freshrss = {
  enable = true;
  baseUrl = "http://freshrss.example.com";
  authType = "none";
  virtualHost = null;
  pool = "";
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346219
