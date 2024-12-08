From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 08 Dec 2024 07:59:54 +0000
Message-ID: <356796.c2525504493@nixpkgs.nixlore.dev>
In-Reply-To: <356796@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#issuecomment-2525504493
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since assertions don't really exist in submodules, we can instead create these assertions from the top-level context by mapping over each policy (we can also simplify this assertion with an XOR operator)

@getchoo you are missing one relevant detail here: The current assert runs in the `apply` function. This is relevant, because *querrying* the policy path from outside will always return a path (returned by `apply`), either taking the path defined in `path` or writing the policy to store and returning that path.
This is relevant, because this means you can't easily check for null/undefined of `<policy>.path` outside.

The alternative is dropping the apply function and inlining it wherever the actual path is required. I did not do this because the previous module using apply. I also figured it'd break peoples configs less hard if behavior stayed roughly similar (previously, you could query the policy path by using `policy.profile` to read).

I am willing to change the assert to a module-global assert instead of specifically in the submodule. I did want to confirm though, because your requested changes alone wouldn't work.
