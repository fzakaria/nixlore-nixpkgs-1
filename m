From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Mon, 04 Aug 2025 10:43:15 +0000
Message-ID: <312452.c3150075549@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-3150075549
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per @fzakaria [on NixOS discourse](https://discourse.nixos.org/t/systemd-1-failed-to-start-virtual-console-setup/44798/6),

starting the service after `local-fs.target` works (https://github.com/JohnRTitor/nix-conf/commit/bec85908082ccb95f2217cfbc5324af8717099f5), which just means it couldn't access the directory before.

```nix
  systemd.services.systemd-vconsole-setup.after = [ "local-fs.target" ];
```

I'll PR this fix.
