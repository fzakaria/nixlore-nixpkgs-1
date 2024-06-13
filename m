From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Thu, 13 Jun 2024 10:06:42 +0000
Message-ID: <303442.c2165204789@nixpkgs.nixlore.dev>
In-Reply-To: <303442@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#issuecomment-2165204789
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, these changes are not backwards compatible.
And there is no official way within SystemD to revert the DynamicUser setting.

Here are the commands I use to migrate the GNS3 state files out of /var/lib/private:

```shell
rm /var/lib/gns3
mv /var/lib/private/gns3 /var/lib/gns3
chown -R gns3:gns3 /var/lib/gns3

rm /var/log/gns3
mv /var/log/private/gns3 /var/log/gns3
chown -R gns3:gns3 /var/log/gns3

chown -R gns3:gns3 /etc/gns3
```

I could add a `system.stateVersion` check in the `systemd.services.gns3-server.preStart` and execute these commands automatically once if the version is greater than 24.05.

Or just raise a warning to the user to let him know, the state files of GNS3 Server needs manual intervention to make GNS3 Server works.

What do you think?
