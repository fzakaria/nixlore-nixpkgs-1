From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeClosure: add `paths` pre-instantiation filtering and sorting
Date: Sat, 03 Aug 2024 00:43:47 +0000
Message-ID: <300722.c2266304570@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722#issuecomment-2266304570
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I still don't like the idea of sorting by hashes (squinting an eye, this should be equivalent to a random shuffle, when perturbing any inputs). I'd rather sort by names first and then by hashes, just to have stable layouts.

It turns out that the order of the paths taken by `exportReferencesGraph` doesn't affect the output content, as `exportReferencesGraph` sorts the printed paths by hashes. However, it could affect the traceback log in terms of evaluation errors.

If we want to change the output order, we'll need to add custom sorting to the `jq` command pipe.
