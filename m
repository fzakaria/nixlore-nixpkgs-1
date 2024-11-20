From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Wed, 20 Nov 2024 07:30:48 +0000
Message-ID: <357447.r2447651687@nixpkgs.nixlore.dev>
In-Reply-To: <357447@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#pullrequestreview-2447651687
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> This is equivalent to the original code.

Not exactly. The original code made the directory and set the permissions atomically, whereas the new code has a small time window where the directory is made but without the proper permissions. This might introduce a security issue.

Does shellcheck also complain about `install` used in similar way? Or how about using `(umask ... && mkdir -p ...)`?
