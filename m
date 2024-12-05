From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Thu, 05 Dec 2024 20:44:20 +0000
Message-ID: <361613.c2521359873@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2521359873
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2¢ would be that PAGER is akin to EDITOR: it is an agreed-upon (not necessarily standardized or codified) environment variable that users may set to indicate what pager they'd like to use, but it should default to *something* — there might be software that fail less-than-gracefully without a pager, and I can't name a single example aside from Jujutsu that has its own builtin pager.

Although, unlike EDITOR, there's no module options AFAICT that overrides the default PAGER setting, which IMO is surprising behavior (and our usage of less is not without bugs at times (see #354377), so I think that could be one area of improvement
