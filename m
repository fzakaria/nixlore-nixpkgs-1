From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mattermost.plugins doesn't install the plugins?
Date: Sun, 23 Jun 2024 10:37:37 +0000
Message-ID: <321536.c2184937979@nixpkgs.nixlore.dev>
In-Reply-To: <321536@nixpkgs.nixlore.dev>
References: <321536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321536#issuecomment-2184937979
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, good to know. I'll try debugging this in a vm (maybe my existing config.json is interfering with something). But looking at the derivation, I still am not sure what  takes the archives from [data/plugins](https://github.com/NixOS/nixpkgs/blob/dd457de7e08c6d06789b1f5b88fc9327f4d96309/nixos/modules/services/web-apps/mattermost.nix#L293) and unpacks them into [plugins/server](https://github.com/NixOS/nixpkgs/blob/dd457de7e08c6d06789b1f5b88fc9327f4d96309/nixos/modules/services/web-apps/mattermost.nix#L81). Is that a default path in mattermost? I can't find a reference to `data/plugins` in my config anywhere, and mattermost system console doesn't seem to find any info about the plugins present in that directory.
