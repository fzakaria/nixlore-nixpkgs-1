From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 14:02:20 +0000
Message-ID: <267640.c1816485356@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1816485356
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, something like this?
> 
> ```
> # FIXME: remove after 23.11 branch-off
> boot.kernelPackages = lib.mkOverride 500 linuxPackages_bcachefs;
> 
> warnings = lib.optional (config.boot.kernelPackages.kernelOlder "6.7") "linuxPackages_bcachefs is deprecated and will be removed in 24.05, set boot.kernelPackages to linuxPackages_testing to suppress this warning";
> ```

Something like this would be better but again, I am not sure if you migrate from 6.4 to 6.7rc1 this way you will have a proper system. I highly suggest writing a more complicated warning with a link to a tracking issue in nixpkgs on how to migrate from 6.4 to 6.7rc1 and what should be the checklist of things to do.
