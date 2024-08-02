From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 13:58:58 +0000
Message-ID: <331524.c2265463196@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#issuecomment-2265463196
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to test this on a aarch64-linux machine, but when accessing the Page it only shows `Make sure that directory "/uploads" exists and is writeable.`
But running this
```
$ ls /var/lib/firefly-iii-data-importer/ -l
total 36
drwxrwx--- 3 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 app
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 configurations
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 conversion-routines
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 debugbar
drwxrwx--- 6 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 framework
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 jobs
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 logs
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 submission-routines
drwxrwx--- 2 firefly-iii-data-importer firefly-iii-data-importer 4096 Aug  2 15:33 uploads
```
shows that it exists and has write permisions.

The log doesn't help either:
```
Aug 02 15:36:25 firefly-importer systemd[1]: Started Firefly-iii Data importer service.
Aug 02 15:36:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:36:25 2024] PHP 8.3.9 Development Server (http://0.0.0.0:9000) started
Aug 02 15:36:37 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:36:37 2024] 192.168.100.10:41208 Accepted
Aug 02 15:36:37 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:36:37 2024] 192.168.100.10:41208 [200]: GET /
Aug 02 15:36:37 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:36:37 2024] 192.168.100.10:41208 Closing
Aug 02 15:38:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:38:25 2024] 192.168.100.10:51804 Accepted
Aug 02 15:38:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:38:25 2024] 192.168.100.10:51804 [200]: GET /
Aug 02 15:38:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:38:25 2024] 192.168.100.10:51804 Closing
Aug 02 15:40:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:40:25 2024] 192.168.100.10:37300 Accepted
Aug 02 15:40:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:40:25 2024] 192.168.100.10:37300 [200]: GET /
Aug 02 15:40:25 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:40:25 2024] 192.168.100.10:37300 Closing
Aug 02 15:43:07 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:43:07 2024] 192.168.100.10:49468 Accepted
Aug 02 15:43:07 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:43:07 2024] 192.168.100.10:49468 [200]: GET /
Aug 02 15:43:07 firefly-importer firefly-iii-data-importer-start[258]: [Fri Aug  2 15:43:07 2024] 192.168.100.10:49468 Closing
```
