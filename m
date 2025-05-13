From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 16:01:53 +0000
Message-ID: <406668.c2877121814@nixpkgs.nixlore.dev>
In-Reply-To: <406668@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#issuecomment-2877121814
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mention in https://github.com/NixOS/nixpkgs/pull/405031, my understanding is we only ever enforced that CI must pass (tautology intended), and CI only ever cared about eval errors in "supported" packages.

I'm all for adopting a stricter convention at least at the `cudaPackages` level, we'd just have to first ensure it's universally applied (notoriously violated by e.g. our handling of cudnn), and then ensure it stays that way (need CI).

We've nominally adopted the rule that namesets of `cudaPackages` should be stable (if one instance has a `cudnn_8_9` attribute, all instnaces must have one, albeit marked broken or unsupported), we failed to enforce it. Specifically `libcudaPath` a fringe case because nobody actually ever references it outside the definition, but it would be sure nice not to have it `throw`ing.


For now I propose we do an ugly fix along the lines of https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083720301

More generally, one goal of https://github.com/NixOS/nixpkgs/pull/406740 is to fix a static set of names guaranteed to exist across all cudaPackages instances
