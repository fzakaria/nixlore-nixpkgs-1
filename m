From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Sun, 21 Apr 2024 21:49:43 +0000
Message-ID: <291245.c2068212915@nixpkgs.nixlore.dev>
In-Reply-To: <291245@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#issuecomment-2068212915
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   ] ++ lib.optionals (pythonOlder "3.9") graphlib-backport;

`lib.optionals` implies a list as an input parameter. Without that it fails the eval for older pythons. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/305843
