From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Tue, 16 Jan 2024 11:19:08 +0000
Message-ID: <281075.c1893544148@nixpkgs.nixlore.dev>
In-Reply-To: <281075@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#issuecomment-1893544148
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, (sorry, I think I really don't know how to be polite in English) but I'm wondering if being extensive and putting ~50 settings parameters is a good choice for maintainers. I'm not fond of rewriting the wheel, especially because the settings will change and we'll have to update those +400 SLOC reserved for settings definition.

I did a quick check on the `settings` options in NixOS (I might be missing other freeform options not named *settings*), and it seems like slskd would become the top 4 module with most options:
```sh
$ man configuration.nix | grep -Eo 'services\..*\.settings' | uniq -c | sort -n | tail
     22 services.sftpgo.settings
     24 services.syncthing.settings
     28 services.parsedmarc.settings
     28 services.transmission.settings
     35 services.system76-scheduler.settings
     37 services.headscale.settings
     43 services.matrix-synapse.settings
     92 services.grafana.settings
    145 services.tor.settings
    149 services.sourcehut.settings
```
