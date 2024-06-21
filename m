From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mattermost.plugins doesn't install the plugins?
Date: Fri, 21 Jun 2024 14:55:51 +0000
Message-ID: <321536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321536
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `services.mattermost.plugins` to add a few tar.gz archives. I see that those get added to `/var/lib/mattermost/data/plugins` on the host after deployment. However, the mattermost module also sets in the config file, the path `/var/lib/mattermost/plugins/server` as the plugin directory (which I think expects unzipped plugin directory). But the archives don't appear to get unzipped.

I am unable to see where the plugin can be enabled from the console too.

In this commit: https://github.com/NixOS/nixpkgs/commit/7cf6855c7f0e17fa3bb3699f951844ec79668654 there used to be a "mattermost plugin add" call; not sure if removing that has changed anything. However, I see that the latest mattermost (9.5.6) also doesn't have a "plugin" command anymore. 

Maybe I'm missing something in getting those plugins used.

cc @numinit -- it seems you authored few of the commits related to the plugins, perhaps you might be able to help with what I'm doing wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321536
