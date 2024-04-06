From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Sat, 06 Apr 2024 11:54:19 +0000
Message-ID: <293838.c2041061702@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2041061702
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> right. `src` not evaluating will not prevent access to other fields in meta, which was the issue before. trying to evaluate `repository` will still be problematic but i'm not sure it's worth adding additional checks to repository to prevent errors related to src. it's possible, checking that sourceProvence isSource, but perhaps not necessary. my point is that adding the repository field will not break current usage.

You don't know that. Current usage can include `toJSON`ing the `meta` attributes of every package in the list. This currently works—I just confirmed it—and would break with your proposed change.

I'm fine with #300286 but I think any PR that makes `meta` depend on `src`, even in the way you're currently endorsing, should be reviewed by more of the community before it is merged.
