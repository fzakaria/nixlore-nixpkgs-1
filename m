From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Sun, 23 Mar 2025 14:56:45 +0000
Message-ID: <376060.c2746257920@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2746257920
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess they didn't think to guard the flags, because it was also a known hack to avoid circular imports.

Performing checks separately avoids circular dependency for test cases, but how does it related to guarding the flags? The flags are mostly plain strings, and has no effect when `doCheck = false`.

In addition, if the flags cause circular dependency, the evaluation would fail. If the evaluation work, it should be safe to merge this PR.
