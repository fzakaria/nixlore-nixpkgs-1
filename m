From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Thu, 05 Jun 2025 19:34:05 +0000
Message-ID: <412880.c2945861275@nixpkgs.nixlore.dev>
In-Reply-To: <412880@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#issuecomment-2945861275
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's... interesting... I successfully build with `nix bulid .#crowdsec-firewall-bouncer`... I'll fix it

Nix will continue using an old version; if the hash exists in the store, it'll skip fetching the source and will use what it has.

We should add `versionCheckHook` to fix this, but currently `cs-firewall-bouncer --version` gives an empty version output for me:
```
version:
BuildDate:
GoVersion: 1.24.3
Platform: linux
```
