From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Mon, 11 Mar 2024 14:13:14 +0000
Message-ID: <294516.c1988541805@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1988541805
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like this approach, but not having a build hook does make it harder to document properly. If `canonicalize-jars-hook` needs to be deprecated, should we mark it as such? We can do this with a warning when it's being used.

I just updated this tracking issue to contain the new information I've gathered the last 2 moths: https://github.com/NixOS/nixpkgs/issues/278518

About deprecating `canonicalize-jars-hook`, I don't think that we can get rid of it, only replace/improve it. This is because `prismlauncher` and `swt` the original 2 packages using it (before I started adding it to other places) actually need it, as they use the `jar` command by itself (or through Cmake's FindJava), which does not have a proper timestamp modification flag  (in versions before `jdk17`).

I have 2 PRs relating to modifying `canonicalize-jars-hook`: one, which just updates it to be good enough and another one, which removes it completely and replaces it with a dedicated program.
https://github.com/NixOS/nixpkgs/pull/278322
https://github.com/NixOS/nixpkgs/pull/286805
