From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 21:11:56 +0000
Message-ID: <353697.c2455710954@nixpkgs.nixlore.dev>
In-Reply-To: <353697@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#issuecomment-2455710954
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pattern does not work for what is probably the most common case: a LICENSE file containing stock licence text like MIT but with the copyright line replaced.

Yes it does:

```nix
  includeLicenses = {
    MIT = "LICENSE";
  };
```

> I am also not sure that manual per‐package work and specification here will scale. I think what we need to be aiming for is something more like a tool that can detect common licence text, split out the copyright notice lines, and assemble an SBOM‐type document with a link to the appropriate licence text. We could then check this and meta.licenses against each other in CI. All the parts for this already exist, but we may have to wire it together somewhat on our end.

If `meta.licenses` can scale, so can this.

Also, this isn't designed to be a permanent solution. This is just designed to be a means to achieve licence compliance until more automated tools can be used to replace it.
