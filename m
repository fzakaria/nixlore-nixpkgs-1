From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nats: configuration verification breaks when using a resolver
Date: Thu, 08 Aug 2024 00:33:05 +0000
Message-ID: <333119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333119
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

since 5ea0207b73c8 (PR  #322035), I got:
```
building '/nix/store/516la877am25wh7szpd4j784r5i30jjd-unit-systemd-journald-.service.drv'...
error: builder for '/nix/store/sd7asy4kwyqjzyzvz8wvp94czgzhbqp5-validate-nats-conf.drv' failed with exit code 1;
       last 2 log lines:
       > nats-server: /nix/store/f1fsjxp8ksjrfx8kc6xb0ymvjz1m8v16-nats.conf:12:4: mkdir /var: permission denied
       >
       For full logs, run 'nix log /nix/store/sd7asy4kwyqjzyzvz8wvp94czgzhbqp5-validate-nats-conf.drv'.
```
first mentioned in https://github.com/NixOS/nixpkgs/pull/322035#issuecomment-2271503711

### Steps To Reproduce
Steps to reproduce the behavior:
1. apply diff with `patch -p1 < patch.diff`
2. run `cd nixos/tests && nix-build nats.nix`

patch.diff
```diff
diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
index c650904e53...2679cfe46b 100644
--- a/nixos/tests/nats.nix
+++ b/nixos/tests/nats.nix
@@ -26,6 +26,14 @@
               inherit password;
             }];
           };
+
+            resolver = {
+                type = "full";
+                dir = "/var/lib/nats/jwt";
+                allow_delete = false;
+                interval = "2m";
+                timeout = "1.9s";
+          };
         };
       };
     };
```
### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@jpds

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240527-0b91a4b`
 - nixpkgs: `/run/current-system/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333119
