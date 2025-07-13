From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Sun, 13 Jul 2025 21:53:20 +0000
Message-ID: <419274.c3067321663@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3067321663
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently set up Paperless (with the default SQLite, on nixos-unstable) and experienced hanging a couple times already. It's not related to logging out, and I haven't figured out what actions it correlates with yet, so it seems random. It *might* correlate with accessing Paperless from multiple browser tabs (either in one browser or from multiple machines/accounts at once).

My config (not very interesting)
```nix
  services.paperless = {
    enable = true;
    port = ports.paperless;
    settings = {
      PAPERLESS_URL = "redacted";
    };
  };
```
I noticed that `systemctl restart paperless-web.service` also hangs, and I observed the service had two processes:
```
1243 granian asginl 127.0.0.1:9103 paperless.asgi:application
1392 granian asginl 127.0.0.1:9103 paperless.asgi:application worker-1
```
I had to `sudo kill -9 1392` (the worker-1 process) for the `systemctl restart` to succeed. It would not respond to SIGTERM.

Next time it freezes, I'm going to try to try to attach a debugger to the hung process and see if I can determine anything about how it's stuck.
