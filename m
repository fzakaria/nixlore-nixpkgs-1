From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 16 Jan 2024 18:31:56 +0000
Message-ID: <279285.c1894302826@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1894302826
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could write a wrapper that converts `JAVA_OPTS` to `--jvm-arg`, and if that is the only incompatible change, then that would make it a seamless change for users.

I do want to balance how much we modify the script as well though, I'm not sure how much we want to modify things since that becomes extra burden for us. In the same vein, simply adding `jdk` to the end of `PATH` might be better than patching the wrapper, since its easier and more flexible for the user.

Perhaps, it would be even better if we just kept the package as is, and just noted the breaking changes in the release notes, to keep the behavior of `jdtls` executable the same as upstream.

PS, no idea why the action checks are failing..
