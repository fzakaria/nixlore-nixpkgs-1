From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 14:08:32 +0000
Message-ID: <311069.c2106259203@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2106259203
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually checked that `python3.tests.pkg-config` builds fine now:
```
❯ nix-build -A python3.tests.pkg-config
[...]
checking pkg-config module python3 in /nix/store/lpi16513bai8kg2bd841745vzk72475x-python3-3.11.9
❌ pkg-config module python3 exists and has version 3.11 when 3.11.9 was expected
[...]
/nix/store/qwvjxvsxf2ylbwbd4izzfnzyjj5gbcaw-check-meta-pkg-config-modules-for-python3-3.11.9
```

Ideally we'd replace the ❌ with something like ⚠ when `versionCheck` is false (or unset) ... and I just realised I know how to do it  :sweat_smile:
