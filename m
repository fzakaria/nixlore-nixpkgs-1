From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Wed, 18 Sep 2024 22:58:34 +0000
Message-ID: <339412.c2359594494@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2359594494
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it should be fine to revert the revert after the `xarMinimal` stuff goes in. `macfuse-stubs` should be able to use `xarMinimal`, since it’s just unpacking a `.xar` archive; that can go in the revert‐revert PR. A from‐source build would be ideal, of course, but shouldn’t be required.

I think that we don’t want `macfuse-stubs` to be part of the bootstrap, so hopefully it won’t cause mass rebuilds after the SDK rework.
