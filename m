From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: throw on unsupported system src access
Date: Fri, 05 Apr 2024 04:50:31 +0000
Message-ID: <301704.c2038923474@nixpkgs.nixlore.dev>
In-Reply-To: <301704@nixpkgs.nixlore.dev>
References: <301704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301704#issuecomment-2038923474
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, why not factor this off into a lib function?  that way if we want to make it do something different in the future (like not throwing an error at all) it's less code to change.

additionally, for downloading native binaries, shouldn't we be using targetPlatfrom instead if hostPlatform?  the "cross compilation" logic seems fairly simple in these cases: just download the binaries for the target platform.
