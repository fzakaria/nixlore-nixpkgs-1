From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 24 Jul 2024 18:40:32 +0000
Message-ID: <314440.c2248675753@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2248675753
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent a lot of time debugging what came down to:

```
   services.radicle = {
     enable = true;
     privateKeyFile = "/run/secrets/radicle/seednode";
-    publicKeyFile = "/run/secrets/radicle/seednode-pub";
+    publicKeyFile = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINIxyouLgGi/RGEeBycs47NuntkAWn6ZAynImFVYsGN6 dpc@ren";
     httpd.enable = true;
     httpd.nginx.serverName = "radicle.dpc.pw";
   };
```

Without this fix, the service would fail with:

```
Jul 24 18:16:55 hetz radicle-httpd[600666]: 2024-07-24T18:16:55.284465Z ERROR Fatal: ssh keygen: length invalid: length invalid: length invalid
```

apparently because it was trying to parse the path to the pubkey file, instead of its content.

It seems like a gotcha or a bug that `privateKeyFile` and `publicKeyFile` are named the same way, but have different semantics. No idea if it's some NixOS convention or not, just reporting for reference, search engines, etc. @ju1m @SuperSandro2000
