From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all-chat: init at 2.6.2
Date: Fri, 02 Feb 2024 12:11:33 +0000
Message-ID: <285719.r1859103860@nixpkgs.nixlore.dev>
In-Reply-To: <285719@nixpkgs.nixlore.dev>
References: <285719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285719#pullrequestreview-1859103860
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed two other things looking at the output:

* There's a few static archives in the `lib` folder ending in `.a` which I think can be removed. This should reduce the closure size by more than 50%.
* There seem to be shared libraries ending in `default` and `avxonly`. Maybe they now build both by default and load the right one at runtime. Hence, we can consider removing the `withAvx2` option. But I have no machine old enough right now to test this for sure.
