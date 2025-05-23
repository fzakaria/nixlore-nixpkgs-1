From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catspeak: init at 0.4.0
Date: Fri, 23 May 2025 12:59:27 +0000
Message-ID: <404932.c2904345555@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932#issuecomment-2904345555
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for contributing to Nixpkgs and for addressing the review feedback you’ve received!

I just want to note that we have [guidelines for package additions](https://github.com/NixOS/nixpkgs/blob/8d1988d31e5795837e3b2af7664b790942a3ee70/pkgs/README.md#quick-start-to-adding-a-package) in our contributor documentation (which is sadly less discoverable than it should be). I’m unsure whether this package would meet these criteria:

> We welcome new contributors of new packages to Nixpkgs, arguably the greatest software database known. However, each new package comes with a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
>
> Before adding a new package, please consider the following questions:
>
> * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
>
> * […]
>
> * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

Do you know of users of your program, and do you intend to continue maintaining it both upstream and in Nixpkgs? I appreciate of course that you are likely using your program to gain familiarity with Nix packaging and Nixpkgs contribution processes. But every package addition imposes some, albeit small, costs on the project (build resources that can delay channel updates; storage costs for cached binaries; maintenance burden as interfaces change and packages break; triage burden from issue reports), so the benefits have to outweigh that. We have a much more lenient bar for package inclusion than most distributions, but we can’t support every tiny one‐off program people write.

In general, it’s probably better to get experience in Nixpkgs by packaging software you use, or are interested in using, that is written by other people – that way we know that at least two people are interested in using it, and we have a separation between upstream and downstream maintainers, which is preferable where possible.

An option for this work to not go to waste would be for you to include this package definition in your program’s repository upstream, through a flake or `default.nix`. That way downstream users can use the package and even integrate it into their system configurations without it being part of Nixpkgs itself.
