From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel: fix incorrect hash for build
Date: Fri, 29 Dec 2023 04:22:29 +0000
Message-ID: <277136.c1871718210@nixpkgs.nixlore.dev>
In-Reply-To: <277136@nixpkgs.nixlore.dev>
References: <277136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277136#issuecomment-1871718210
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's concerning - that hash was correct when I last bumped this. If that hash is changing, then that means the `generateProtobufCode` step isn't reproducible like I thought it was. I assumed `buf` did some version locking to prevent this sort of thing from happening, but I guess that's not the case.

I don't think it's the PR you mentioned - I just tried to build zitadel with that commit reverted in my nixpkgs checkout, and it fails the same way. The protobuf generation step is where the hash mismatch is, and that shouldn't pull in sass at all (unless buf has it as a dependency somewhere).

If it's failing like this, I'd be inclined to mark the package broken, since there's no guarantee this package would still continue to build in the future, even after this patch. Would like to hear any thoughts more experienced maintainers than I have on the matter.
