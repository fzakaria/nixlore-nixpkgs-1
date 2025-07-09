From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs should do something to stop line endings being converted to CRLF
Date: Wed, 09 Jul 2025 12:18:40 +0000
Message-ID: <423762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423762
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As absurd-looking the situation described in the title is, it is a real thing happening in some otherwise reasonable-seeming workflows. This was found trying to debug local build problems at #421200.

@sxmair did not provide the full logs but the symptoms are clear: Everything gets rebuilt, and promptly fails. Specifically `bootstrap-tools` gets a different hash than expected, and fails with this confusing message:

```
: not foundvfmsncamj00syrsyihr8hra70ic0jkj9-unpack-bootstrap-tools.sh: line 5: 
error: Cannot build '/nix/store/pnn9q0q55xsxyqwgn0ilffamhkjfhid5-bootstrap-tools.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/bx5zx1mxng79fmggmxldzw53vlbx7cb4-bootstrap-tools
```

What happened was that this copy of the Nixpkgs repo was cloned on Windows into WSL's file share with Git option `core.autocrlf = true`. This mangled every file with line endings CRLF instead of LF, and now bootstrap-tools is different. It also makes bash choke on an empty line that now has a sole CR in it.

This took infuriatingly long and some lucky inspiration to diagnose. The first line of output pointing to line ending problems only seems obvious in hindsight. What's more, it's hard to tell that Git has performed this on the files: running `git status` even on Linux in WSL shows an apparently clean worktree.

It would be great if Nixpkgs could check for this and bail early. I tried to add a check somewhere but I can't figure out where I should put it, so I'm reporting this as an issue in case anyone can take a look.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423762
