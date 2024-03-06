From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timezone: stop using mode direct-symlink for linking localtime
Date: Wed, 06 Mar 2024 18:44:16 +0000
Message-ID: <284641.c1981554411@nixpkgs.nixlore.dev>
In-Reply-To: <284641@nixpkgs.nixlore.dev>
References: <284641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284641#issuecomment-1981554411
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the same issue:
```
error: builder for '/nix/store/596cj5v942ms8dbfsmsz5fm69a7yghmr-etc-lowerdir.drv' failed with exit code 1;
       last 1 log lines:
       > cp: cannot stat '/etc/zoneinfo/Europe/Berlin': No such file or directory
       For full logs, run 'nix log /nix/store/596cj5v942ms8dbfsmsz5fm69a7yghmr-etc-lowerdir.drv'.
```

Is there a workaround? (Apart from unsetting `time.timeZone`.)
