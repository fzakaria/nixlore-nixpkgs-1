From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove --preserve-env in sudo
Date: Sun, 23 Jun 2024 18:04:06 +0000
Message-ID: <321771.c2185256117@nixpkgs.nixlore.dev>
In-Reply-To: <321771@nixpkgs.nixlore.dev>
References: <321771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321771#issuecomment-2185256117
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my side all good 😊, I am also the option that it's a nice idea to keep compatible with sudo-rs if possible, so I wanted to test it out.
> 
> Wrapper invocation for non nextcloud users work fine.

To make it compatible with the `exec` command we have either to do 

```
$sudo env NEXTCLOUD_CONFIG_DIR="${datadir}/config"   OC_PASS="$OC_PASS"
```

or 

```
NEXTCLOUD_CONFIG_DIR="${datadir}/config"   OC_PASS="$OC_PASS" $sudo
```

Tho in case we keep OC_PASS , we should not expose it.

OC_PASS is used for `--password-from-env` (like @Ma27 already mentioned) --> https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/occ_command.html
That could be a nice thing for creating users declarative (in case we want to do that at some point as we could also query the available users and create it from a password file if not existing or so [just wild guessing for what we could use it in our context]).
