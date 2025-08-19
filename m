From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: use correct Python version
Date: Tue, 19 Aug 2025 12:20:49 +0000
Message-ID: <326044.c3200535022@nixpkgs.nixlore.dev>
In-Reply-To: <326044@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044#issuecomment-3200535022
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m woe to deviate from upstream since extensions expect a fixed Python version for a given Blender version, and may break even if Blender itself works. It’s also not just Blender but the whole ecosystem of VFX somewhat converges. It looks like [the upcoming Blender 5.0 will not update Python](https://projects.blender.org/blender/blender/issues/113157), which is not surprising as [the VFX Reference Platform](https://vfxplatform.com/) 2025 is still Python 3.11, and 2026 is draft. That said, I know other distros do deviate from upstream, but the first search result for “arch blender python” is [someone having issues because they deviate](https://bbs.archlinux.org/viewtopic.php?id=261980)…

> I can't see where upstream defines the recommended python version

In this PR’s diff there is a test that asserts against the Blender src. Blender upstream only supports that version, no others.

> Python 3.11 is EOL in nixpkgs

I tried to find a Python versioning policy for Nixpkgs, but could not. Is there one somewhere I can refer to, or could you elaborate on the policy? (Python 3.11 is still supported upstream till October 2027, but I understand supporting multiple Python versions in Nixpkgs is likely a lot of effort and Hydra time.)
