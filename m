From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sun, 23 Nov 2025 07:40:31 +0000
Message-ID: <422272.c3567586340@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3567586340
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you could make it an explicit throw, you could catch that with tryEval. And then it could be made non-breaking. So i think you should change 'optionAttrsetToDocList' as well to make it non-breaking. It could print a warning about omited options from docs, rather than failing completely.
Preserving the current behavior in case of incompatible type trees.
