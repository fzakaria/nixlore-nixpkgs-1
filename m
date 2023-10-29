From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitue-all-files: Change the separator from \0 to \n.
Date: Sun, 29 Oct 2023 19:00:48 +0000
Message-ID: <263834.c1784198105@nixpkgs.nixlore.dev>
In-Reply-To: <263834@nixpkgs.nixlore.dev>
References: <263834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263834#issuecomment-1784198105
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Mickael-Roger, welcome to nixpkgs!

This seems like it'll require some more changes. I believe there's probably a reason as to why this is using `\0` in the first place. According to the `xargs` manpage:

> Because Unix filenames can contain blanks and newlines, this default behaviour is often problematic; filenames containing blanks  and/or newlines  are  incorrectly  processed  by  xargs.   In these situations it is better to use the -0 option, which prevents such problems. When using this option you will need to ensure that the program which produces the input for xargs also uses a null character as a separator.  If that program is GNU find for example, the -print0 option does this for you.

The xargs manpage also specifies for the `-0` option which seems to still be present:

```
   -0, --null
          Input  items  are  terminated  by  a null character instead of by whitespace, and the quotes and backslash are not special (every
          character is taken literally).  Disables the end of file string, which is treated like any other  argument.   Useful  when  input
          items might contain white space, quote marks, or backslashes.  The GNU find -print0 option produces input suitable for this mode.
```

Considering the possibility that there might be files with newlines and all sorts of oddities using this, it would be better to try to figure out where the additional 0s are coming from.

Also, you have a small typo in the commit message/PR title
