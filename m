From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: locales are missing from the source tree
Date: Tue, 18 Mar 2025 16:55:10 +0000
Message-ID: <390590.c2734017348@nixpkgs.nixlore.dev>
In-Reply-To: <390590@nixpkgs.nixlore.dev>
References: <390590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390590#issuecomment-2734017348
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `services.forgejo.settings.server.STATIC_ROOT_PATH` and this will fix your issue.

Also, you probably don't need 

```nix
systemd.tmpfiles.rules = [
  "d ${cfg.dataDir} 0755 appuser appuser - -"
];
```

either, given the NixOS module sets

https://github.com/NixOS/nixpkgs/blob/437ae0fb4ec8678769296a3cf01a4dd9ac01342a/nixos/modules/services/misc/forgejo.nix#L604

If I may ask, what made you want to set `STATIC_ROOT_PATH` in the first place?
