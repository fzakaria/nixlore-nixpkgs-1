From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper1-gpl: init at 1.3.0
Date: Thu, 21 Aug 2025 22:36:50 +0000
Message-ID: <425484.c3212270301@nixpkgs.nixlore.dev>
In-Reply-To: <425484@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484#issuecomment-3212270301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is in how the espeak-ng workaround requires hardcoding both the architecture platform and the python version.

```nix
  postConfigure = ''
    cd /build/source
    mkdir -p /build/source/_skbuild/linux-x86_64-3.13/cmake-build/espeak_ng/src
    cp -r ${espeak-ng-src} /build/source/_skbuild/linux-x86_64-3.13/cmake-build/espeak_ng/src/espeak_ng_external
  '';
```

This should be done in a way that doesn't hardcode both of these values within a package phase since this will cease to work once in future versions of Python in nixpkgs and ARM support is absent.

I haven't looked at this PR in a while, but I imagine the solution would be to create a espeak-ng override using one of the latest commits to get around the old release in nixpkgs.

Also, the `meta.maintainers` attribute needs to have at least one maintainer attribute from `maintainers/maintainer-list.nix` this is a hard blocker. Make sure to add yourself there if you haven't already and add yourself here or find another maintainer willing to put their name here; I am not that maintainer.

``` nix
# ...
    maintainers = with lib.maintainers; [ ];
# ...
```
