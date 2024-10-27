From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 27 Oct 2024 12:15:33 +0000
Message-ID: <308097.c2439991486@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2439991486
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DaRacci @NovaViper @michaelblakeman @Pandapip1 would any of you be opposed to merging this as-is (no CUDA support), and then doing the following (could just react with 👍 or 👎 , I just want to get your feedback, since you're the ones it might affect 😄 ):
> 
>     1. New PR which updates ALVR to 20.11.1
> 
>     2. Make a  new PR `alvr-bin` with the drv that @DaRacci wrote (cuda-support)
> 
>     3. Issue tracking that alvr from source does not have any CUDA support
> 
> 
> I don't think we can expect that that @jopejoe1 continue to work on this, as they might be time/energy/overhead/interest constrained.
> 
> Alternatives would be to open another PR with the changes from here + some alvr-bin.
> 
> Also, I've tried adding cuda support, but 1. I know NOTHING about cuda 2. I don't have any nvidia GPU to try it out on. So I've basically just looked at other packages, and tried to make sense of it. Maybe someone could try these changes and play around with it? [eyJhb@ff18c1b](https://github.com/eyJhb/nixpkgs/commit/ff18c1bfa498c6a79fb3ea5207678bc79be44e45)

I'm fine with getting this merged without CUDA working, although it may be worth adding a warn assertion for if cudaSupport is enabled when building this package to inform users to use alvr-bin if we get that drv added to this PR, alternatively that can be done in another.

I'll try to give your possible CUDA fix a test tomorrow when I've got some time.
