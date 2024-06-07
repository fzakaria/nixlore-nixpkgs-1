From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Fri, 07 Jun 2024 04:28:43 +0000
Message-ID: <316695.c2153916556@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2153916556
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well there we go. I was about to say that you *can* actually check with `keyctl`, but it seemed frustrating to parse out and all that so I'd rather just fix it upstream. But we don't have to! Nice.

@JohnRTitor Any chance of getting a subcommand or `unlock` flag to do this check? It'd be great to have that in the `ExecCondition`. As is we'll still needlessly re-invoke clevis, which might be troublesome. Maybe `-c` should exit non-zero when the key is already loaded?
