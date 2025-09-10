From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Wed, 10 Sep 2025 15:11:01 +0000
Message-ID: <419274.c3275409639@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3275409639
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I'm having the same parent issue, but no clear relation to `inotify`:

```console
$ journalctl --output with-unit -u 'paperless-*' | grep -E 'kill|inotify'
...
Thu 2025-08-14 01:30:24 JST mochi paperless-consumer.service[1752628]: [2025-08-14 01:30:24,886] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Fri 2025-08-15 00:51:55 JST mochi paperless-consumer.service[1839300]: [2025-08-15 00:51:55,707] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Fri 2025-08-15 01:30:24 JST mochi paperless-consumer.service[1843529]: [2025-08-15 01:30:24,795] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Fri 2025-08-15 15:16:24 JST mochi init.scope[1]: paperless-web.service: Main process exited, code=killed, status=9/KILL
Sat 2025-08-16 01:30:24 JST mochi paperless-consumer.service[1873491]: [2025-08-16 01:30:24,788] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Sun 2025-08-17 01:30:23 JST mochi paperless-consumer.service[1901909]: [2025-08-17 01:30:23,840] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Mon 2025-08-18 01:30:24 JST mochi paperless-consumer.service[1929956]: [2025-08-18 01:30:24,795] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Mon 2025-08-18 17:46:46 JST mochi init.scope[1]: paperless-web.service: Main process exited, code=killed, status=9/KILL
Mon 2025-08-18 17:50:28 JST mochi init.scope[1]: paperless-web.service: Main process exited, code=killed, status=9/KILL
Tue 2025-08-19 00:11:57 JST mochi init.scope[1]: paperless-web.service: Main process exited, code=killed, status=9/KILL
Tue 2025-08-19 01:30:24 JST mochi paperless-consumer.service[1957148]: [2025-08-19 01:30:24,845] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
Wed 2025-08-20 01:30:18 JST mochi paperless-consumer.service[1983782]: [2025-08-20 01:30:18,798] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /var/lib/paperless/consume
...
```

I see a bunch of cases where it's preceded by a database lock contention, some cases where there's a different exception, and a bunch of cases where there is no apparent (potential) trigger at all. Might be an issue with exception handling in general?
