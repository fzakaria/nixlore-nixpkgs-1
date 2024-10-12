From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: build with `apple-sdk_15`, propagate `apple-sdk_12`
Date: Sat, 12 Oct 2024 15:29:57 +0000
Message-ID: <348027.c2408602065@nixpkgs.nixlore.dev>
In-Reply-To: <348027@nixpkgs.nixlore.dev>
References: <348027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348027#issuecomment-2408602065
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do at least need the functional parts of this change, because right now we’re on the wrong versions for the Qt update and the build SDK and deployment target are swapped.

> I kinda want to just yeet qtModule, it's barely even helpful anymore

We want to build Qt itself with the latest SDK but `qtbase` only propagates the minimum supported version to other packages. Without `qtModule`, every module would need to have a conditional `apple-sdk_qt` (or similar) manually in its build inputs; would you consider that acceptable, or is there some other way we could achieve the same effect?

Re the patches: the `mkspecs` ones can go or at least be highly reduced, but which others do you have in mind?
