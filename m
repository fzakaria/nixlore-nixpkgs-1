From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsteg: 0.2.2 -> 0.2.13, fixing missing runtime dependency, update meta
Date: Tue, 21 Nov 2023 10:46:50 +0000
Message-ID: <268784.rc1400386110@nixpkgs.nixlore.dev>
In-Reply-To: <268784.patch.f929a8a71305@nixpkgs.nixlore.dev>
References: <268784@nixpkgs.nixlore.dev> <268784.patch.f929a8a71305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268784#discussion_r1400386110
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zsteg/Gemfile.lock b/pkgs/tools/security/zsteg/Gemfile.lock
> @@ -1,19 +1,25 @@
> [...]
> +    zsteg (0.2.13)
> +      iostruct (>= 0.0.5)
> +      prime
> +      zpng (>= 0.4.5)
>  
>  PLATFORMS
> -  ruby
> +  x86_64-linux

Is this because you have tested on x86_64-linux only? (and sadly, I will have done it on x86_64-linux only as well)
I do not think `zsteg` requires platform being x86_64-linux. If not, please update `meta.platforms` to require `x86_64-linux`
