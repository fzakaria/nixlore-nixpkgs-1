From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Sun, 24 Nov 2024 23:06:48 +0000
Message-ID: <357718.c2496308010@nixpkgs.nixlore.dev>
In-Reply-To: <357718@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#issuecomment-2496308010
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also there's a gen binary (which crashes but that's probably because I don't have any cloudquery data) and probably has a too generic name, consider renaming it to cloudquery-gen.

I don't know how that `gen` binary got built. I compiled the source code by hand and it only produces the `cli` binary. I've also downloaded their pre-built binary and it doesn't include `gen`.

Somehow, the Nix builder creates it. If I can't find how it gets created, I could add a `postInstall` command to delete it: 

`rm $out/bin/gen`

Interestingly, searching for the issue upstream, I've found this: [feat(cli)!: Remove gen command](https://github.com/cloudquery/cloudquery/pull/2022). So I think this `gen` command currently serves no purpose and it can be safely deleted.

What do you think?
