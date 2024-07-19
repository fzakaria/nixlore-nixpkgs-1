From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Fri, 19 Jul 2024 21:49:06 +0000
Message-ID: <328422.rc1685024195@nixpkgs.nixlore.dev>
In-Reply-To: <328422.rc1684346918@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.rc1684346918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1685024195
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/0001-xevdm_util-Avoid-skipping-cnt_tmp-values.patch b/pkgs/by-name/xe/xevd/0001-xevdm_util-Avoid-skipping-cnt_tmp-values.patch

Actually, the reason I addressed it is that I was approaching this as "Fix it in a way that can be upstreamed." The warning generated for those extra cnt_tmp increments does fail the build so the upstreamable way of fixing it was taking a look at the code and agreeing with the compiler that it's probably a mistake, instead of disabling promotion of warnings to errors.
