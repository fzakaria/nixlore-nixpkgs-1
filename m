From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sun, 19 Oct 2025 01:24:41 +0000
Message-ID: <424464.c3419121246@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-3419121246
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there needs to be some documentation around enabling plugins?
For example, new settings are needed:
```
services.navidrome.settings.Plugins = {
  Enabled = true;
  Folder = "${config.services.navidrome.package}/share/plugins";
};
```

This is the most basic example, you can have multiple instances of symlinks to plugins to have multiple instances of a plugin, so it won't always be the plugins dir.
