From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud non-default datadir results in empty configuration directory
Date: Fri, 18 Jul 2025 00:44:34 +0000
Message-ID: <356973.c3086117184@nixpkgs.nixlore.dev>
In-Reply-To: <356973@nixpkgs.nixlore.dev>
References: <356973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356973#issuecomment-3086117184
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any relation with my [issue](https://github.com/NixOS/nixpkgs/issues/403785)?

It seems they related. The workaround helps.

Issue still exist. And the workaround should be posted on wiki

_If you use datadir on another storage device (probably remote storage, e.g. NFS) and have problem with config.php not being updated - use this workaround_
```
    fileSystems."/var/lib/nextcloud" = {
      device = "/mnt/storage/nextcloud";
      options = [ "bind" ];
    };
```
Something like that
