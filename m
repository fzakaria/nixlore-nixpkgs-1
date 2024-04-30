From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] testers.hasPkgConfigModules: add optional version check
Date: Tue, 30 Apr 2024 20:37:21 +0000
Message-ID: <307770.c2087170414@nixpkgs.nixlore.dev>
In-Reply-To: <307770@nixpkgs.nixlore.dev>
References: <307770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307770#issuecomment-2087170414
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add test cases to `pkgs/build-support/testers/hasPkgConfigModules/tests.nix`?

Done, and thanks: the `zlib-does-not-have-ylib` test made me notice a very odd bug:
```bash
a=0
((a++))  # Increments a and returns 1, which causes the script to exit under `set -e`
((a+=1)) # Increments a but does not return the result, does not cause an error
```

PS: Sorry, forgot to `git pfusch` first
