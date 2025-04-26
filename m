From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Enhancement] Better SCRIPT_DIRECTORY detection in Bash scripts
Date: Sat, 26 Apr 2025 23:38:03 +0000
Message-ID: <402168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402168
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash is known for its [pitfalls](https://mywiki.wooledge.org/BashPitfalls).
There is even a [Haskell-based linter](https://www.shellcheck.net/) for it.

Here I will focus on the infamous SCRIPT_DIRECTORY.
In some sense, Bash knows the current location of the script it is executing, however there is no easy and clean way to do it.

After seeking around Google and Stack Overflow, I found this very complete [blog post](https://www.binaryphile.com/bash/2020/01/12/determining-the-location-of-your-script-in-bash.html).

TL;DR:

```sh
SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
```

My proposal is to find all those SCRIPT_DIRECTORY instances around Bash code (not only Bash files, but custom phases too) and change them to the above "macro".

edit:

The motivations for this issue are:

- Defensive programming.

  I believe we should employ a more defensive approach while programming for Bash.  
  In this sense, even if the current code does not fail, we should employ a more robust code.

- Uniformization. 
 
  I have found at least three styles of "this script directory" codes spread around the repo. 
  It would be good if one and only one implementation was used for all of them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402168
