From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cupsd: CUPS cannot resolve mDNS printer addresses via avahi: System error
Date: Thu, 20 Nov 2025 22:30:42 +0000
Message-ID: <395253.c3560396666@nixpkgs.nixlore.dev>
In-Reply-To: <395253@nixpkgs.nixlore.dev>
References: <395253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395253#issuecomment-3560396666
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing the package, and now... I kinda get the same result. But the old `.local` name still resolves with no printers added, and auto-discovered one has a different and long name? And that short `.local` name can now be pinged while the Ethernet cable is connected and active. Which is strange. I don't know where I got the `.local` name from.

This is what I get when I try to print a document:

```
cupsd[1680]: Saving printers.conf...
cupsd[1680]: Generating printcap /etc/printcap...
cupsd[1680]: Saving job.cache...
cupsd[1680]: Saving subscriptions.conf...
cupsd[1680]: [Job 26] Adding start banner page "none".
cupsd[1680]: [Job 26] Queued on "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" by "user".
cupsd[1680]: REQUEST localhost - - "POST /printers/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx HTTP/1.1" 200 726 Create-Job successful-ok
cupsd[1680]: [Job 26] File of type application/pdf queued by "user".
cupsd[1680]: [Job 26] Adding end banner page "none".
cupsd[1680]: [Job 26] Started filter /nix/store/8l535sk3vl84dc3v1rnr848ckrprm761-cups-progs/lib/cups/filter/universal (PID 295709)
cupsd[1680]: [Job 26] Started backend /nix/store/8l535sk3vl84dc3v1rnr848ckrprm761-cups-progs/lib/cups/backend/implicitclass (PID 295710)
cupsd[1680]: REQUEST localhost - - "POST /printers/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx HTTP/1.1" 200 277047 Send-Document successful-ok
cupsd[1680]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 237 CUPS-Add-Modify-Printer successful-ok
cupsd[1680]: Printer "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" modified by "root".
cupsd[1680]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 237 CUPS-Add-Modify-Printer successful-ok
cupsd[1680]: [Job 26] No suitable destination host found by cups-browsed, retrying later
cupsd[1680]: REQUEST localhost - - "POST / HTTP/1.1" 200 185 Renew-Subscription successful-ok
```

`xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx` — printer name in GNOME printer settings and on http://localhost:631/printers (queue name).

So yeah, no success.

---

OK...I knew that there is some chance that restarting _something_ might give a different result, since adding libraries doesn't affect running stuff. So I rebooted, logged in, connected to the printer via Wi-Fi (while connected to VPN through wired connection), opened document, created print job... And after several long silent seconds it started printing! Awesome!

So...I guess this issue can be marked as resolved? I can create a PR that adds the missing package when printing is enabled. https://github.com/NixOS/nixpkgs/pull/463582
