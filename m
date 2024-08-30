From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 16:49:17 +0000
Message-ID: <338264.c2321957363@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2321957363
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the reason to have this as a separate package just getting fetching to work properly? If that can be solved it seems better to update the main Bazel package rather than carrying around multiple versions indefinitely.

Thank you, I realize I didn't really provide any specifics here. Changing how deps are fetched shouldn't be a big deal normally, but we are giving up a good bit of control over resolution and fetching, and I don't fully trust that the new method will remain correct or stable over time. The previous method of fetching used to be able to resolve everything necessary to build the package outside of using Bazel directly. Unfortunately, some changes to how Bazel resolves deps broke our method of resolution and fetching essentially for good. [This comment](https://github.com/NixOS/nixpkgs/issues/318833#issuecomment-2158859843) has a summary of the problem and links to a more detailed discussion.

Bazel does not guarantee reproducibility in its fetches, so using Bazel to fetch its deps means taking on some level of risk. I don't want to preclude that this is stable enough to use going forward, and I don't want a problem to mean that we no longer have a working Bazel 7 package. These concerns might not be enough to warrant having a separate package, but I wanted to make them known and get others' perspectives.

> Nits:
> 
>     * Package name should be `bazel_7_3`.
> 
>     * Commit message subject should be `bazel_7_3: init at 7.3.0`, or `bazel: 7.1.2 -> 7.3.0` if it gets merged in (that way ofborg will build it in CI).

👍 I will make these changes if we end up sticking with a new package here.
