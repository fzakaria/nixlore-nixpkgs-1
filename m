From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Thu, 01 Feb 2024 09:17:22 +0000
Message-ID: <285505.c1920860156@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1920860156
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, it fails at the very very end of the process with:
```
failed: error: cycle detected in build of '/nix/store/mghxbx8vp6zw0rph914rxy4i0zifk03j-xrootd-5.6.6.drv' in the references of output 'bin' from output 'dev'
```

I bisected that back to [this commit](https://github.com/xrootd/xrootd/commit/fe268eb622e2192d54a4230cea54c41660bd5788) but I am not sure about how to solve it.
