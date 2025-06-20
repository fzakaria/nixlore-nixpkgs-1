From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 20 Jun 2025 19:39:34 +0000
Message-ID: <418140.c2992621301@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2992621301
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, there are 2 formats for manpages: 'mandoc' (https://man.openbsd.org/mdoc.7) and 'plain man'. Modern `man` supports both, but I suspect on other platforms there's `man` implementations (or other tools) that only support the 'plain man' format, not the 'mandoc' one.

The manpages for openssh are written in mandoc. Depending on the value of `mantype`, the openssh build process either just copies the mandoc manpage, or uses the `mdoc2man.awk` script to convert to 'plain man' format.

However, it seems `mdoc2man.awk` has a limitation that it doesn't yet support the `Ns` macro (which puts 2 inputs together without adding a space between it) when it appears inside an `Ic` block (for 'command names').

While specifying `mantype=doc` might be fine for nixos (as our tools probably can process mandoc format just fine), of course it's also nice to fix the limitation in `mdoc2man.awk` upstream: https://github.com/openssh/openssh-portable/pull/578
