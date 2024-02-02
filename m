From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timezone: stop using mode direct-symlink for linking localtime
Date: Fri, 02 Feb 2024 21:17:33 +0000
Message-ID: <284641.c1924709403@nixpkgs.nixlore.dev>
In-Reply-To: <284641@nixpkgs.nixlore.dev>
References: <284641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284641#issuecomment-1924709403
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't the following code work:
> 
> ```
> lib.optionalAttrs (config.time.timeZone != null) {
>   localtime.source = "/etc/zoneinfo/${config.time.timeZone}";
>   localtime.mode = "symlink";
> };
> ```
> 
> This keeps the indirection because the systemd requirements, but fixes perlless activation since creating a symlink to a non-existent absolute path is allowed.
> 
> It looks like `direct-symlink` is a hack to get a symlink but `gid` or `uid` was set for some reason:
> 
> https://github.com/NixOS/nixpkgs/blob/5fd6c33068e0c63011559ec4711e26107e4d8b6b/nixos/modules/system/etc/setup-etc.pl#L113-L134
> 
> Neither are the case here, so it is likely safe to remove this entirely.

I believe the systemd patch will need to be updated too:
https://github.com/NixOS/nixpkgs/blob/a5ae45e45af0a697a219eb4da2827fe3cf4e9374/pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch#L73
