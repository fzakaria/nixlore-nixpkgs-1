From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Wed, 29 Nov 2023 13:59:44 +0000
Message-ID: <269551.c1831949028@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1831949028
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `/bin/bash`:
- The error message in this situation is already much clearer:
```
$ echo '#!/bin/bash' > foo
$ chmod u+x foo
$ ./foo
zsh: ./foo: bad interpreter: /bin/bash: no such file or directory
```
(EDIT: err, `bash`'s error message *is* significantly worse than `zsh`'s here. `fish` is great, though.)
- Shebangs are a much more accessible and well-known part of the linux userspace environment, so users are far more likely to understand the problem enough to start solving it just from that error message. They `ls /bin` and realize it really isn't there. That prompts further questions and googling, and they get answers about how nixos is different here.
- It isn't just bash. It's a plethora of different interpreters that you'd need to supply endpoints for (`python`, `python3`, `ruby`, `node`, etc), just to show an error message. An error message that's far less necessary because of the above points.
- Interpreters being installed in different locations is already a cross-distro issue, even without considering nixos. Some distros put `foo` in `/bin`, others in `/usr/bin`. The widely accepted solution of using `/usr/bin/env` in your shebangs *does* work on nixos, so this isn't so much of a nixos-specific problem.
