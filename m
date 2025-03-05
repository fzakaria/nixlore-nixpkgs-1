From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Wed, 05 Mar 2025 16:56:37 +0000
Message-ID: <385259.c2701531481@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2701531481
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't really thinking about changing the CIL objects.  I was essentially just thinking of grepping all the /nix/store/* paths that it contains, and writing them to e.g. `$out/nix-support/cil-deps`  That will allow nix to find the dependency.

Oh, I see, my bad, totally misunderstood your intentions 😔 

That would definitely be possible, however I'd make a different tool for it, perhaps a `cil-strings` or something similar. One thing that we need to consider is the [new Roslyn compiler feature](https://github.com/dotnet/roslyn/blob/main/docs/features/string-literals-data-section.md) that stores string literals differently as UTF-8 in the `.data` section instead of UTF-16 strings in the string interning table.
