From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 17:28:07 +0000
Message-ID: <397133.c2787174690@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#issuecomment-2787174690
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do run msbuild several separate times though, at least: restore, build, publish. I suspect it's probably _not_ helping that much though, if at all. I'll try to measure it at some point.

The MSBuild server would only be used for builds I assume, however I'm not so sure.

> Edit: there are also things like VMR which use a lot of separate builds.

I don't believe these share any significant context. I think this is more meant for things like incremental builds and maybe some startup time. However if you still feel unsure about disabling it, I'm not entirely against keeping the current approach, considering it'll only happen if someone runs `postBuild` manually.

Edit: considering VMR which has multiple separate builds, wouldn't it still suffer from this, considering on the postBuild stage of each stage the context is dropped?
