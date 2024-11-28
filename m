From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Thu, 28 Nov 2024 21:53:03 +0000
Message-ID: <357447.rc1862712213@nixpkgs.nixlore.dev>
In-Reply-To: <357447.patch.d5f1d755e5b6@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev> <357447.patch.d5f1d755e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#discussion_r1862712213
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -384,14 +384,11 @@ in
> [...]
>            rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
>          '' + ''
> -            mkdir -m 0700 -p /var/cache/cups
> -            mkdir -m 0700 -p /var/spool/cups
> -            mkdir -m 0755 -p ${cfg.tempDir}
> -
> -            mkdir -m 0755 -p /var/lib/cups
> +            (umask 077 && mkdir -p /var/cache/cups /var/spool/cups)

I just realized that this can e.g. also create `/var/cache` with perms 700, whereas it probably should have 755 (at least my `/var/cache` has that).

What's the consequence of that?

Looking at my system:

```
$ ls -l /var/cache/
total 107632
drwx------ 3 root          root              4096 Jan 19  2024 apparmor
drwxrwx--- 3 root          lp                4096 Nov 26 17:21 cups
drwxr-xr-x 3 root          root              4096 Nov 27 08:34 fwupd
drwxr-xr-x 2 fwupd-refresh fwupd-refresh     4096 Dec 28  2023 fwupdmgr
...
```

I think this means that if cups creates `/var/cache` with 700 perms, fwupd might fail to use `/var/cache/fwupdmgr`.

Should we revert?`
