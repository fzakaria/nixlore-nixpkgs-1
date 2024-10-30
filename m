From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Wed, 30 Oct 2024 11:50:32 +0000
Message-ID: <351678.c2446821240@nixpkgs.nixlore.dev>
In-Reply-To: <351678@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#issuecomment-2446821240
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the repo has a bunch of things that are not needed to build agnos itself

I don't think that's a huge deal. We often just `fetchFromGitHub` here in the Nixpkgs land, and a few extra files in the repo do not really hurt. :slightly_smiling_face:

> For testing, you can have a look at the docker based infrastructure I am using here

Oh I did look at it *a lot* for my implementation :slightly_smiling_face: I'm afraid re-using these configs verbatim might not be viable due to various reasons, but they were of huge help for me writing the NixOS test here.

We could in theory re-use the systemd units from the `agnos` repo via [systemd.packages](https://search.nixos.org/options?channel=24.05&show=systemd.packages). But the units are so "thin" (not a lot of options defined) that I don't think it's necessarily worth the effort in this case - we have to override several things in the NixOS module anyway, and at that point, why bother.
