From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 12:09:49 +0000
Message-ID: <273384.c1851914680@nixpkgs.nixlore.dev>
In-Reply-To: <273384@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#issuecomment-1851914680
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could document this by making each module declare its state locations, and then gather that up. Added benefit is that you can use it with an actual configuration, or even derive more configuration from it.

If a module implementation were to look like the following, it would imply being able to determine both all locations statically (by ignoring `state.<name>.enable`), for docs, as well as determining the locations in use by your actual config.
```
  config = mkMerge [
    (mkIf cfg.enable ...)
    {
      state."my-module" = {
        locations = [
          "/var/lib/my-module";
        ];
        enable = cfg.enable;
      };
      meta.maintainers = ...;
    }
  ];
```
