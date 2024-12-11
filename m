From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-signing-helper: init at 1.3.0, 1.3.0 -> 1.4.0
Date: Wed, 11 Dec 2024 12:29:20 +0000
Message-ID: <361907.r2495524978@nixpkgs.nixlore.dev>
In-Reply-To: <361907@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907#pullrequestreview-2495524978
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Even after fixing the hash and rebuilding, I noticed this fails at `checkPhase`

You can turn this off with `doChecks=false;`, but you'd need to provide a comment with a valid reason why they dont work

The error is `fork/exec /bin/bash: no such file or directory`, which implies that something expects FHS, when it is of course not present within a nix build. Potentially you could use `buildFHSEnv` to make the tests run properly?
