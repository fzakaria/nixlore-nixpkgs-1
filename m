From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Tue, 02 Apr 2024 20:21:27 +0000
Message-ID: <293838.c2033024595@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2033024595
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was mildly skeptical before that computing attributes in `meta` from other parts of the derivation is a good idea, and now I'm more so. Why are we doubling down on this design choice and telling contributors (in a comment they have to find by following the stack trace!) to add redundant data to their packages if this causes more problems? We could instead let this defaulting logic live in a non-central, non-critical location, namely the one place that OP wants to consume this, and let `meta` be a dumb source of raw data that can't possibly cause evaluation problems again.
