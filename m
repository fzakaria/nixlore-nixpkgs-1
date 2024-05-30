From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: add libnvrtc to torch's runpath
Date: Thu, 30 May 2024 15:29:24 +0000
Message-ID: <315694.c2139949044@nixpkgs.nixlore.dev>
In-Reply-To: <315694@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694#issuecomment-2139949044
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I apply the same change to bin.nix as well

Yes, IIRC it suffered from the same problem

> And what is the best way to test this PR?

I think I ran something like `torch.randn(10, 10).to("cuda").det().item()` with and without the patch. Would be nice to add something of the sort to passthru (gpu) tests

> 619 packages failed to build:

@siraben I presume this was just a fluke?:)
