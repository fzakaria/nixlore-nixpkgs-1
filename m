From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: Implemented configuration verification
Date: Tue, 06 Aug 2024 14:58:13 +0000
Message-ID: <322035.c2271503711@nixpkgs.nixlore.dev>
In-Reply-To: <322035@nixpkgs.nixlore.dev>
References: <322035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322035#issuecomment-2271503711
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break when using a resolver.

```
building '/nix/store/516la877am25wh7szpd4j784r5i30jjd-unit-systemd-journald-.service.drv'...
error: builder for '/nix/store/sd7asy4kwyqjzyzvz8wvp94czgzhbqp5-validate-nats-conf.drv' failed with exit code 1;
       last 2 log lines:
       > nats-server: /nix/store/f1fsjxp8ksjrfx8kc6xb0ymvjz1m8v16-nats.conf:12:4: mkdir /var: permission denied
       >
       For full logs, run 'nix log /nix/store/sd7asy4kwyqjzyzvz8wvp94czgzhbqp5-validate-nats-conf.drv'.
```

to test:

```patch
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

The [documentation](https://docs.nats.io/running-a-nats-service/configuration/securing_nats/auth_intro/jwt/resolver) mentions `dir: './jwt'`, but I got a similar error.
```
nats-server[897]: nats-server: /nix/store/5ggrpiqs09627hlxlyhhnqpgz2q0cc7m-validate-nats-conf:12:4: mkdir ./jwt: read-only file system
```
