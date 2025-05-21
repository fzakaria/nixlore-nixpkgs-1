From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dep-logic: 0.5.0 -> 0.5.1
Date: Wed, 21 May 2025 12:14:31 +0000
Message-ID: <409181.c2897734212@nixpkgs.nixlore.dev>
In-Reply-To: <409181@nixpkgs.nixlore.dev>
References: <409181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409181#issuecomment-2897734212
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The darwin failures are because the builds are not running with `sandbox = false` and because `/Library/Frameworks/Python.framework/Versions` directory exists on the machine running nixpkgs-review.
> 
> https://github.com/frostming/findpython/blob/658f7bd7828923b3fa2d5caa483f6606531808ae/src/findpython/providers/macos.py#L19-L35
> 
> My machine does not have the directory, and thus it works fine even with `sandbox = true`.
> 
> After I created the directory by running `sudo mkdir -p /Library/Frameworks/Python.framework/Versions` it started failing for me too.

Should we report issue to upstream or merge without fix? (because test doesn't affect user who uses binary cache)
