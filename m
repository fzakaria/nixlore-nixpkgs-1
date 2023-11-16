From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2-2.13.33 failing due to urllib3 2.0
Date: Thu, 16 Nov 2023 11:52:00 +0000
Message-ID: <267864.c1814295930@nixpkgs.nixlore.dev>
In-Reply-To: <267864@nixpkgs.nixlore.dev>
References: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864#issuecomment-1814295930
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(all tests done on nixpkgs master)

The overrides seem to work. `strace aws 2>&1 | rg urllib3` reports `/nix/store/ikc6ld5g58ky0xqkcq8bq3af0jqlmcbj-python3.11-urllib3-2.0.5/lib/python3.11/site-packages`. The store path has a misleading name since only the src attribute is overriden (not the version).

Contents of `/nix/store/ikc6ld5g58ky0xqkcq8bq3af0jqlmcbj-python3.11-urllib3-2.0.5/lib/python3.11/site-packages/urllib3/_version.py`: `__version__ = "1.26.18"`

> `/nix/store/2h9jfrb402bfga02h9v1m2wfrjrrsj17-python3.11-urllib3-2.0.5/`

I'm not sure where this store path comes from. It might be from the default Python 3 pkgs set.

How did you install awscli2 from nixpkgs-unstable?
