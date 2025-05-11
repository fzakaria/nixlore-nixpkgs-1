From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: fix and clean up multiplex builder package selection logic
Date: Sun, 11 May 2025 14:47:30 +0000
Message-ID: <405707.c2869915266@nixpkgs.nixlore.dev>
In-Reply-To: <405707@nixpkgs.nixlore.dev>
References: <405707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405707#issuecomment-2869915266
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something like broken = config.cudaSupport && (<existing arguments OR’d together>)

But where do you want to add that? EDIT: If you mean the python package, I think we should not do that. The bug is on cudaPackages side, and the error the python package should display is that it depends on a package unsupported by the platform IMO

>  have some sort of placeholder attribute in the CUDA package sets when none of the manifest entries correspond to the Nix system doing evaluation.

👍🏻 that's what we need to [restore](https://github.com/NixOS/nixpkgs/pull/405707?notification_referrer_id=NT_kwDOAJRS1LMxNjMyMzIxMzAyMzo5NzIwNTMy&notifications_query=is%3Aunread#discussion_r2083539732)
