From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: ignore empty `paths` derivations containing an empty file
Date: Sat, 14 Sep 2024 11:56:20 +0000
Message-ID: <325140.c2350965084@nixpkgs.nixlore.dev>
In-Reply-To: <325140@nixpkgs.nixlore.dev>
References: <325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325140#issuecomment-2350965084
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unintuitively

I think this is where we disagree: I think it's unintuitive to put a file into a builder that's supposed to operate on directories.

And making a distinction between whether a file is empty (you can put it in there) and non-empty (you can't) really seems like a good candidate for another Nix quirk. I mean, the difference to directories is: you can put non-empty directories in there, but you can't do the same with files.

> For reference, Nixpkgs extensively uses touch $out:

Yes.
What I fail to understand is why any of these are supposed to belong into a `buildEnv` invocation.
