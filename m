From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 11:19:31 +0000
Message-ID: <267247.c1825526869@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825526869
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `breakpointHook` to dump the build environment and compare it to the devshell environment. They are a number of differences in the `cmakeFlags`. I thus used the `cmakeFlags` from the `build` environment (that fails) in the develop environment (which succeeds), and this still succeeds. So it's something else: either another part of the environment that differ (but beside sandbox-specific paths and settings, the rest seems to be mostly semantically identical), or another sandbox effect.
