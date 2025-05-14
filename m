From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-source-version: escape question mark in old url
Date: Wed, 14 May 2025 20:53:52 +0000
Message-ID: <407147.r2841493917@nixpkgs.nixlore.dev>
In-Reply-To: <407147@nixpkgs.nixlore.dev>
References: <407147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407147#pullrequestreview-2841493917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

The line 235 use `-r` (`--regexp-extended`) flag so all of the special characters of [BRE syntax](https://www.gnu.org/software/sed/manual/html_node/BRE-syntax.html#BRE-syntax) need to be escaped, including the ones that would require to be prefixed with backslash in BRE to have non-literal meaning.

Since question mark is one of them this is an improvement.

The escaping regex still does not cover all special characters and the comment is incorrect (the store path character restrictions do not apply to `url`(`s`) directly) but it is not necessary to fix that in this PR.

One way to do that would be dropping the `-r` flag on line 235, which should reduce the characters that need to be escaped to `*.^$[]\`. Plus `|`.

Curiously, it can be escaped but only when the `s` command delimiter is `|`. Otherwise, it turns to alternative syntax:

```ShellSession
$ echo "foo|bar" | sed 's|foo\|bar|hello|g'
hello
$ echo "foo|bar" | sed 's#foo\|bar#hello#g'
hello|hello
```

Yuck, we should probably just rewrite the whole script in Python.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
