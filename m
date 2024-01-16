From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Tue, 16 Jan 2024 23:17:20 +0000
Message-ID: <278277.c1894673836@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1894673836
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the overlay from here: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1878292158

I still get a bunch of errors from kbfs.service:
```
Jan 16 23:12:33 tower kbfsfuse[3842971]: 2024-01-16T23:12:33.716054Z ▶ [WARN kbfs mounter.go:41] 017 KBFS failed to FUSE mount at /home/sean/keybase: fusermount: exit status 1
Jan 16 23:12:33 tower kbfsfuse[3842971]: 2024-01-16T23:12:33.716064Z ▶ [ERRO kbfs mount_interrupter.go:52] 018 Mounting the filesystem failed: fusermount: exit status 1
Jan 16 23:12:34 tower kbfsfuse[3842971]: 2024-01-16T23:12:34.268991Z ▶ [WARN kbfs keybase_service_util.go:43] 019 serviceLoggedIn: Failed to fetch TLF ID for user's public TLF: API network error: doRetry failed, attempts: 3, timeout 13.5s, last err: Get "https://api-0.core.keybaseapi.com/_/api/1.0/user/lookup.json?fields=basics&load_deleted_v2=1&multi=1&username=<MYACCOUNTNAME>": tls: failed to verify certificate: x509: certificate signed by unknown authority (error 1601)
Jan 16 23:12:34 tower kbfsfuse[3842971]: 2024-01-16T23:12:34.871352Z ▶ [WARN kbfs kbfs_ops.go:2126] 01a Can't get inbox: In resolving '<MYACCOUNTNAME>': unknown user assertion [tags:FBOID=<POSSIBLESECRET>]
```
The "failed to verify certificate" part would appear to be the cause.
