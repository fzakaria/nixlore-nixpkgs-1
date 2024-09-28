From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sat, 28 Sep 2024 12:05:39 +0000
Message-ID: <339050.c2380618182@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2380618182
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may breaks my config, I will try to create a reproduce

See https://github.com/hellodword/nixpkgs/commit/9380d6d8eb316b34d086c55f191df749f752ab08

```
keepPerm # [    4.866204] logrotate[789]: error: failed to rename /var/log/private/foo/log to /var/log/private/foo/log.1: Permission denied
keepPerm # [    4.877441] systemd[1]: logrotate.service: Main process exited, code=exited, status=1/FAILURE
keepPerm # [    4.878462] systemd[1]: logrotate.service: Failed with result 'exit-code'.
keepPerm # [    4.882842] systemd[1]: Failed to start Logrotate Service.
```
