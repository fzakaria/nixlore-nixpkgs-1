From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Catrridges fails to create image previews for games
Date: Tue, 06 Feb 2024 21:39:42 +0000
Message-ID: <284608.c1930795215@nixpkgs.nixlore.dev>
In-Reply-To: <284608@nixpkgs.nixlore.dev>
References: <284608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284608#issuecomment-1930795215
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the wait, been a bit busy and didn't have time for a large rebuild :p

#286814 solves this. you can test it with the following command

```
nix run \
  --extra-substituters 'https://getchoo.cachix.org' \
  --extra-trusted-public-keys 'getchoo.cachix.org-1:ftdbAUJVNaFonM0obRGgR5+nUmdLMM+AOvDOSx0z5tE=' \
  'github:getchoo/nixpkgs/c28f7f70d344caa30007a75ccea807a70e7b42dd#cartridges'
```

using my cachix cache should help you avoid any rebuilds caused by the change in libtiff for the next few days
