From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.pam: remove `with lib;`
Date: Wed, 21 Aug 2024 22:01:05 +0000
Message-ID: <336404.r2252014456@nixpkgs.nixlore.dev>
In-Reply-To: <336404@nixpkgs.nixlore.dev>
References: <336404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336404#pullrequestreview-2252014456
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Test this with the following command:

```
nix-build --expr 'with import ./. { }; lib.filterAttrs (name: value: lib.hasPrefix "pam" name) nixosTests'
```
