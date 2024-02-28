From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add support for upholds and upheldBy
Date: Wed, 28 Feb 2024 23:44:08 +0000
Message-ID: <287743.c1970104198@nixpkgs.nixlore.dev>
In-Reply-To: <287743@nixpkgs.nixlore.dev>
References: <287743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287743#issuecomment-1970104198
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like if I do

```
systemd.services."banana".upheldBy = [ ... ];
```

This value does not get propagated to `systemd.units."banana"` like they appear to do for `wantedBy` or `requiredBy`. But if I write

```
systemd.units."banana".upheldBy = [ ... ];
systemd.services."banana" = { # other stuff };
```

then things work as expected :shrug:
