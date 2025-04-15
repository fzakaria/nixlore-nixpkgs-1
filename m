From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/anubis: Add common Open Graph and webmaster email settings
Date: Tue, 15 Apr 2025 03:59:35 +0000
Message-ID: <398483.c2803715726@nixpkgs.nixlore.dev>
In-Reply-To: <398483@nixpkgs.nixlore.dev>
References: <398483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398483#issuecomment-2803715726
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2025年4月15日 11:40:12 GMT+08:00、NullCube ***@***.***> より:
>nullcubee left a comment (NixOS/nixpkgs#398483)
>
>> it's worth noting that settings which apply to all instances can already be set via `defaultSettings` by users.
>
>Actually, they can't. To be honest, I'm not entirely sure how your module all works, but I do know that unless the options are explicitly declared in `commonSubmodule`, they do not show up in the systemd unit when defined via `defaultOptions`, hence this PR. They do show up if you define it per instance, however. 
>
Well that's embarrassing. It hadn't occurred to me to actually check non-predefined options during testing.

>So on second thought, it seems like that behavior wasn't intended and it should probably be fixed instead of just adding more options?
>
Yes, I would rather the bug be fixed instead. We could probably also get rid of the hacky `mkDefaultOption` function as well. Let me know if you'd work on a fix, otherwise I'll open a PR to fix it in a bit.
