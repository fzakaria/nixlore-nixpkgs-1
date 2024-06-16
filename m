From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: remove rocblas override
Date: Sun, 16 Jun 2024 12:39:46 +0000
Message-ID: <320202.r2121407492@nixpkgs.nixlore.dev>
In-Reply-To: <320202@nixpkgs.nixlore.dev>
References: <320202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320202#pullrequestreview-2121407492
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As of now, I'm against merging for two reasons:
1. I already created pr #319205 to fix this problem, which adds the ollama-rocm package, which should automatically add it to the nix cache. This means that it won't need to be built by every user; the main package and all dependencies should be automatically cached.
2. I enabled those tensile overrides because ollama wouldn't use my gpu without them at that time.

You said "Ollama works just fine without the rocblas override", but have you actually checked that your gpu is being used? In case you weren't aware, ollama will automatically fallback to cpu if it can't access the gpu for some reason.

If your gpu _is_ being used properly, I would test if it now works for me, but I unfortunately don't have the time or hardware resources at the moment to properly test this. I'm currently on a borrowed laptop, since my computer is having severe hardware issues and is unusable (probably the motherboard, or maybe the ram). I am sorry for being unable to properly address this pr at the moment.

I'm fine with keeping this pr open, and I'll return to it and test it properly when I'm eventually able to, but for now I think it best to keep it blocked indefinitely.

See also related issue #316919.
