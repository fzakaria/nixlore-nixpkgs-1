From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Sun, 22 Feb 2026 17:04:54 +0000
Message-ID: <270763.c3941375008@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-3941375008
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not easy but I figured it out:

```
$ rm result*
$ nix build .#libtypec^* --lazy-trees
$ ls result*
result
result-dev
result-lib

$ nix path-info -r ./result | grep gtk
/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk+3-3.24.51
$ nix path-info -r ./result-dev | grep gtk
$ nix path-info -r ./result-lib | grep gtk
```
