From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 06:37:55 +0000
Message-ID: <330917.c2257579580@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2257579580
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would happen if the patches don't apply cleanly to a newer kernel?

It would fail to build, but CachyOS is usually much faster with kernel updates than NixOS, and they tend to prepare patches for a branch while it's still in the release candidate stage. It should be fine most of the time if we update just the patchset. 

If there's some kernel version that the patches don't apply cleanly to, we could just pin a different one by temporarily setting 
```nix
source = {
  version = "…";
  hash = "…";
};
```

instead of `source = allKernels."${branch}";`
