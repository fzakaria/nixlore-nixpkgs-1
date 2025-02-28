From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/redmine: Can't send email via system-sendmail + Postfix due to hardening (since NixOS 24.11)
Date: Fri, 28 Feb 2025 04:57:27 +0000
Message-ID: <384998.c2689720206@nixpkgs.nixlore.dev>
In-Reply-To: <384998@nixpkgs.nixlore.dev>
References: <384998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384998#issuecomment-2689720206
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@pvgoran](https://github.com/pvgoran) Since the log messages complain about missing IPv6, could you please try this? Also, make sure to enable `NoNewPrivileges` again.
> 
> ```
> systemd.services.redmine.serviceConfig.RestrictAddressFamilies = lib.mkForce [
>   "AF_UNIX"
>   "AF_INET"
>   "AF_INET6"
> ];
> ```

I tried this before (and re-tried it now), it does not work, with or without `NoNewPrivileges`.

In my experience, both `RestrictAddressFamilies` and `NoNewPrivileges` have to be disabled for `sendmail` to work.
