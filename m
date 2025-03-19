From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: fix unixd config v2 support
Date: Wed, 19 Mar 2025 18:55:21 +0000
Message-ID: <391085.c2737707729@nixpkgs.nixlore.dev>
In-Reply-To: <391085@nixpkgs.nixlore.dev>
References: <391085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391085#issuecomment-2737707729
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great idea ! I don't think there is any downside to swap to from v1 to v2, from my view v2 bring new features but the config schema is break between versions (notably 'pam_allowed_login_groups' location)
I'm not really familliar with `mkRenamedOptionModule`, following [example](https://github.com/NixOS/nixpkgs/blob/7d4abf4e5199fbe4c765d3a0d9a673b46965056e/nixos/modules/config/qt.nix#L79) I've seen on nixpkgs I should `imports` this:
 ```nix
(lib.mkRenamedOptionModule [ "services" "kanidm" "unixSettings" "pam_allowed_login_groups" ] [ "services" "kanidm" "unixSettings" "kanidm" "pam_allowed_login_groups" ])
```

but [my current try](https://github.com/samos667/nixpkgs/commit/89a4bae2f336e9c88940c64d398c31eaa432016d) complain about `'cannot find attribute 'services.kanidm.unixSettings.pam_allowed_login_groups''`

I'm doing something wrong ?
