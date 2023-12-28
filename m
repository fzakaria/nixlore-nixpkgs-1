From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Thu, 28 Dec 2023 17:13:42 +0000
Message-ID: <274479.c1871355181@nixpkgs.nixlore.dev>
In-Reply-To: <274479@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#issuecomment-1871355181
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it's basically just changing the semantics of `"all"` where `["all" "zink" "d3d12"]` would be the upstream semantics?

We have specific code-paths that only enables when we have "zink" and "d3d12" in the list, even though "all" also enables "zink" and "d3d12", so right now we're breaking upstream behaviour.
