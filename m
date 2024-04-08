From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocblas times out on hydra
Date: Mon, 08 Apr 2024 14:12:42 +0000
Message-ID: <301937.c2042867065@nixpkgs.nixlore.dev>
In-Reply-To: <301937@nixpkgs.nixlore.dev>
References: <301937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301937#issuecomment-2042867065
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I am not sure. I have not found specific information about how  long it should actually take for builds to time out.

 What I did so far is check and see that there is only one package that is part of ROCm, which has an explicit timeout set: `rocsolver` has a timeout of 4h.
This recently timed out after less than 3h here: https://hydra.nixos.org/build/254023071
And succeeded to build after more than 3h here: https://hydra.nixos.org/build/254390757
`composable_kernel`, which does not have a timeout set, tries to build for much longer than that.

That makes me think that dependencies which are not cached count towards the time budget of a given package.
