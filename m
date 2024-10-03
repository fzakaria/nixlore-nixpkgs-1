From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add all aliases to all-packages
Date: Thu, 03 Oct 2024 12:51:24 +0000
Message-ID: <346020.c2391343492@nixpkgs.nixlore.dev>
In-Reply-To: <346020@nixpkgs.nixlore.dev>
References: <346020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346020#issuecomment-2391343492
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I'd like it to look like:

* every kernel gets a `passthru.pkgs = packagesFor self`
* `boot.kernelPackages` is deprecated in favor of `boot.kernelPackage = pkgs.linux_6_11`
* `boot.extraKernelModules` takes `kernelPkgs: [ kernelPkgs.foo ]`
* `linuxPackages_whatever.kernel` becomes a deprecated alias for `linux_whatever`
* all the `linuxPackages_whatever.foo` become deprecated aliases for `linux_whatever.pkgs.foo`
