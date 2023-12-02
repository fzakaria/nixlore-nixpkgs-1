From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qmk on aarch64-darwin.
Date: Sat, 02 Dec 2023 16:30:09 +0000
Message-ID: <270986.c1837196336@nixpkgs.nixlore.dev>
In-Reply-To: <270986@nixpkgs.nixlore.dev>
References: <270986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270986#issuecomment-1837196336
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilytrau I think it needs to check `targetPlatform.isDarwin` there and when determining `meta.badPlatforms` (instead of `hostPlatform.isDarwin`). I have a patch for that, but it’s also failing to build due to the clang 16 update. I’m still working on the patch for that.
