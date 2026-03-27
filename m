From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Fri, 27 Mar 2026 10:04:13 +0000
Message-ID: <473285.c4141516655@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#issuecomment-4141516655
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260327100413.4fCCaUf2PtbMkpCKhozDBOwdNStVKE8Bre4omkw71bw@z>

**Update:** I took some time today to learn about `systemd-analyze security` and heavily hardened the Jelu module's `serviceConfig`.

I've managed to drop the systemd exposure score down to a **3.5 (OK)** (from an original 5.3 (MEDIUM)), which is about as tight as we can lock it down given the stack.

---

For context on the trade-offs:
- **Calibre (Chromium) constraints:** I had to leave `CapabilityBoundingSet` un-emptied and keep `~@privileged` out of the `SystemCallFilter`. Calibre spawns a headless QtWebEngine (Chromium) to parse metadata, which requires `capset` to configure its own internal sandboxing and will crash if we strip those privileges.
- **Java / Netty constraints:** We can't use `MemoryDenyWriteExecute=true` because the JVM's JIT compiler requires it. I also explicitly allowed `AF_NETLINK` in `RestrictAddressFamilies` to prevent Netty's SSL routing from hitting 10-second timeouts.
- **SSL:** Added `SSL_CERT_FILE` to the environment block so Calibre's Python scripts and Java can properly resolve NixOS's root certificates for external API calls (Google Books, Open Library, etc.).

Tested everything, and it seems to works as intended!

If you detect anything that might cause problems, please mention it!
