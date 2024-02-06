From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Tue, 06 Feb 2024 06:50:41 +0000
Message-ID: <284135.c1928886397@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1928886397
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never got around to reviewing the original PR, so I guess here's my chance to review this one. I think the *code* looks good as is, but I question some of the design.

I rather don't like the way `sort-key` and `default` are handled here. IMO `sort-key` should be used to group profiles and specialisations, not default and non-default. I understand that the reason you've done it this way is because there's no way to specify the default in `loader.conf` such that a known-bad default won't be booted automatically. But I consider that a deficiency in systemd-boot (https://github.com/systemd/systemd/issues/31215) that should be fixed, rather than worked around.

On that note, I greatly dislike how specialisations of a known-bad generation are the first fallback tried. Using `sort-key` to group by specialisation would avoid this. i.e. The boot order would look like `Gen 2; Gen 1; Gen 2 Spec A; Gen 1 Spec A`.

So I sort of think we need:

1. @r-vdp's PR #283547 to group by specialisation,
2. A solution to https://github.com/systemd/systemd/issues/31215

Actually, I wonder if #283547 isn't even quite right. Rather than allowing the system derivation to choose its own `sort-key`, it seems to me like `sort-key` should just be equal to `nixos-${profile_name}-${specialisation_name}`
