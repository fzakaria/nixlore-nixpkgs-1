From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostname --fqdn` broken with nsncd
Date: Sun, 15 Oct 2023 23:10:52 +0000
Message-ID: <261269.c1763531895@nixpkgs.nixlore.dev>
In-Reply-To: <261269@nixpkgs.nixlore.dev>
References: <261269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261269#issuecomment-1763531895
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, this is most likely [nix-community/nsncd#9](https://github.com/nix-community/nsncd/pull/9).
> If you want, can you check if using nsncd from this PR fixes the problem for you?

`nsncd` tests fail at that PR. Setting `doCheck = false` gets a successful build, which then passes the `hostname --fqdn` test in `nixosTests.hostname.explicitDomain`, but it fails on the `dnsdomainname` test.
