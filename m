From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmap: 3.0.0 -> 4.1.1
Date: Sun, 09 Jun 2024 08:04:16 +0000
Message-ID: <318277.r2106107571@nixpkgs.nixlore.dev>
In-Reply-To: <318277@nixpkgs.nixlore.dev>
References: <318277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318277#pullrequestreview-2106107571
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/318277#issuecomment-2156045587)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-318277-1]$ sudo ./results/zmap/bin/zmap -p 22,80 192.168.1.0/24
Jun 09 10:02:53.151 [INFO] zmap: By default, ZMap will output the unique IP addresses of hosts that respond successfully (e.g., SYN-ACK packet). This is equivalent to running ZMap with the following flags: --output-module=csv --output-fields=saddr --output-filter='success=1 && repeat=0' --no-header-row. If you want all responses, explicitly set an output module or set --output-filter="".
Jun 09 10:02:53.151 [INFO] dedup: Response deduplication method is window with size 1000000
Jun 09 10:02:53.184 [INFO] recv: duplicate responses will be excluded from output
Jun 09 10:02:53.184 [INFO] recv: unsuccessful responses will be excluded from output
 0:00 0%; send: 4 1 p/s (120 p/s avg); recv: 0 0 p/s (0 p/s avg); drops: 0 p/s (0 p/s avg); hitrate: 0.00%
192.168.1.1,80
192.168.1.1,22
192.168.1.4,22
192.168.1.254,80
192.168.1.51,22
 0:01 13%; send: 512 done (7.83 Kp/s avg); recv: 5 5 p/s (4 p/s avg); drops: 0 p/s (0 p/s avg); hitrate: 0.98%
[...]
 0:09 100% (0s left); send: 512 done (7.83 Kp/s avg); recv: 5 0 p/s (0 p/s avg); drops: 0 p/s (0 p/s avg); hitrate: 0.98%
Jun 09 10:03:02.186 [INFO] zmap: completed
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
