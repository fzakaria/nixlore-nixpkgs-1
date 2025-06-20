From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 20 Jun 2025 14:03:23 +0000
Message-ID: <418140.c2991760431@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2991760431
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into why this is happening a bit more, the root cause seems to be this script:

https://github.com/openssh/openssh-portable/blob/master/mdoc2man.awk

This script is not run if the mantype is `doc` but is if it's `man`.

By coincidence, @raboof seems to have recently touched this script upstream, but I don't think that caused it, since the weird `Ns` and other control code behavior can be dated back to 2007-era nixpkgs.

@raboof does the fix mentioned above improve the formatting at all for you?
