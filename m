From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 12:11:50 +0000
Message-ID: <318306.c2158178691@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#issuecomment-2158178691
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli it's not for journal, it's because adm has read access to most of /var/log, so it opens up syslog and stuff. I'd like to avoid removing groups from the user if it's not necessary personally.

There's nothing in the tmpfiles shipped with NixOS granting access to `/var/log`, only `/var/log/journal`, so this has no effect in terms of allowing more log files to be read out of the box.

I'd prefer this to be opt in, due to the security implications and principle of least privilege, and  `adm` being used to allow `sudo` in some cases.

After all, it's only a `systemd.services.alloy.serviceConfig.SupplementaryGroups` away, or even better, access be allowed on the logs themselves, by granting the `alloy` user access to log files through ACLs.
