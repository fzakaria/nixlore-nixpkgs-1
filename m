From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Sun, 14 Jan 2024 19:37:28 +0000
Message-ID: <275031.c1891051051@nixpkgs.nixlore.dev>
In-Reply-To: <275031@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#issuecomment-1891051051
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2xsaiko This broke my production deployment of dovecot2 with the following error:

```
Jan 14 18:34:30 amadeus dovecot2-pre-start[3655287]: sievec: Error: stats: open(/run/dovecot2/old-stats-mail) failed: No such file or directory
Jan 14 18:34:30 amadeus dovecot2-pre-start[3655287]: after: line 1: error: require command: unknown Sieve capability `fileinto'.
Jan 14 18:34:30 amadeus dovecot2-pre-start[3655287]: after: line 4: error: unknown command 'fileinto' (only reported once at first occurrence).
Jan 14 18:34:30 amadeus dovecot2-pre-start[3655287]: after: error: validation failed.
Jan 14 18:34:30 amadeus dovecot2-pre-start[3655287]: sievec: Fatal: failed to compile sieve script '/var/lib/dovecot/sieve/after'
```
