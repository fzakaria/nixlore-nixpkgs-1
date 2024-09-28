From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sat, 28 Sep 2024 15:23:45 +0000
Message-ID: <339050.c2380707703@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2380707703
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please try adding ReadWritePaths = [ "/var/log" ].

```diff
+          systemd.services.logrotate.serviceConfig = {
+            ReadWritePaths = [
+              "/var/log"
+              "/var/log/private"
+              "/var/log/private/foo"
+            ];
+          };
```

Tried this but no luck
