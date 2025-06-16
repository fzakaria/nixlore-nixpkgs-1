From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Mon, 16 Jun 2025 03:34:07 +0000
Message-ID: <270763.c2975001897@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-2975001897
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woo! Thanks to @mweinelt's help on Matrix, I'm getting close!

```
$ rm result*
$ nix build .#libtypec^* --lazy-trees
$ ls result*
result
result-dev
result-lib

$  nix path-info -r ./result | grep gtk
/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49

$ nix path-info -r ./result-dev | grep gtk
/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49

$ nix path-info -r ./result-lib | grep gtk
```

So... it's close. Ideally the `result-dev` should not depend on GTK3...

I think this is because of `result-dev/nix-support/propagated-build-inputs`, but I'm not sure what to do about it here.
