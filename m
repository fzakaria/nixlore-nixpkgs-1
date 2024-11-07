From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Thu, 07 Nov 2024 11:48:26 +0000
Message-ID: <272838.c2462032820@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2462032820
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks, learned something new. I "enabled" `cudaSupport` by building `tensorflowWithCuda` before, which did not trigger this. Should be fixed now.
> 
> Yes, they are slightly different. `tensorflowWithCuda` only overrides the `cudaSupport` argument for the `tensorflow` package, while enabling `cudaSupport` globally will affect the entire `nixpkgs` package set.

Yes... in our case, the thing is that `cudaCapabilities` is currently conditionalized on `config.cudaSupport`, so it doesn't pick up `cudaPackages.cudaFlags.cudaCapabilities` when building as `tensorflowWithCuda`, but it does so when globally setting the config flag (https://github.com/NixOS/nixpkgs/pull/272838/files#diff-3f9c997aafe20e8949648d4babbf03af7c4864c517b7cf3611d6a6e42610257aL74).

Not sure whether this is sensible, though. Maybe it slipped through when I considered the global push for preferably using `cudaSupport` from `config` instead of overrides. And maybe it's better to have the same behaviour regarding `cudaCapabilities` no matter how `cudaSupport` got enabled.
