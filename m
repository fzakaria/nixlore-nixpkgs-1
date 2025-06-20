From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 20 Jun 2025 20:13:20 +0000
Message-ID: <418140.c2992680665@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2992680665
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change the 'Ns' disappears from the `~C` section of `ssh.1` as well.

However, interestingly, the problem where not only `command` but also the rest of the paragraph is underlined remains. The generated 'plain man' code for this is now:

```
\fB!\&\fIcommand\fP\fP
allows the user to execute a local command if the
```

The question here is whether the 'previous font' feature (`\fP`) is supposed to allow nesting or not. I couldn't find a straight answer in https://www.gnu.org/software/groff/manual/groff.html#index-font_002c-previous_002c-selecting-_0028_005cf_005b_005d_002c-_005cfP_0029 , so I can't really tell if this is an `mdoc2man.awk` issue or a `man` issue.
