From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Thu, 19 Jun 2025 14:50:42 +0000
Message-ID: <418140.c2988393111@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2988393111
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by the "--mantype=man" configure flag in pkgs/tools/networking/openssh/common.nix, which I have traced back to deb889e5f25a0505356bc4ad1f2258b5079060e9, a commit from - I kid you not - 18 years ago. I'm pretty sure that flag should just be changed to "--mantype=doc", which I have verified fixes the issue and doesn't introduce any new dependency or anything
