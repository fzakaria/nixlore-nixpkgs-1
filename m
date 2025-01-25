From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 25 Jan 2025 20:57:42 +0000
Message-ID: <369777.c2614097507@nixpkgs.nixlore.dev>
In-Reply-To: <369777@nixpkgs.nixlore.dev>
References: <369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369777#issuecomment-2614097507
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is in master branch, you can either wait a couples of days until it hits unstable, or not use Samba4Full package, or disable Ceph in samba4Full:

```nix
services.samba = {
  enable = true;
  package = pkgs.samba4Full.override {
    enableCephFS = false;
  };
};
```
