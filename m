From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.0 -> 4.1.1
Date: Sun, 04 Feb 2024 16:15:24 +0000
Message-ID: <285539.c1925809785@nixpkgs.nixlore.dev>
In-Reply-To: <285539@nixpkgs.nixlore.dev>
References: <285539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285539#issuecomment-1925809785
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The vulnerabilities fixed by Sylabs Singularity CE 4.1.1 only affect the releases 4.1.0-rc.1 and 4.1.0. Version 4.0.2 on Nixpkgs release 23.11 is not affected. This means that we don't have to backport this one for security reasons.
2. Reading through the upstream release node from 4.0.3 to 4.1.1, the change behaviors and defaults seem mild. Considering that they are all 4.x.x, it should be fine to backport.
3. The version bump commits from 4.0.2 to 4.1.0 doesn't contain additional expression changes. Cherry-picking those commits goes smoothly without conflicts.
4. Based on the previous point, backporting singularity from 4.0.2 to 4.1.0 is not likely to increase the likelihood of conflicts for future backports.
