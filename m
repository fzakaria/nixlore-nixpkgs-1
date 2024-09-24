From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma[56]: SDDM wayland session with no home requires `/bin/bash` (LDAP issue)
Date: Tue, 24 Sep 2024 10:47:30 +0000
Message-ID: <344185.c2370916774@nixpkgs.nixlore.dev>
In-Reply-To: <344185@nixpkgs.nixlore.dev>
References: <344185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344185#issuecomment-2370916774
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDDM uses `$SHELL`: https://github.com/sddm/sddm/blob/4ec29a8bba033d475f197693fac6cb0c383a1da2/data/scripts/wayland-session#L4

Your PAM module presumably sets it to /bin/bash which is wrong.
