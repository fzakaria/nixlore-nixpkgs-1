From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-provided systemd hardening options are prone to cause problems for downstream users
Date: Fri, 22 Dec 2023 20:02:16 +0000
Message-ID: <270637.c1868032222@nixpkgs.nixlore.dev>
In-Reply-To: <270637@nixpkgs.nixlore.dev>
References: <270637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270637#issuecomment-1868032222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything fs related could be merged in with `// reccomendedFsHardeningFlags`. With this paradigm, yours would be `allTheFlags // { butNotThisOne = false; }`.

This would make adding anything new to allTheFlags a major undertaking and potentially breaking a lot of services. We do not have tests for everything and it is not possible to test all the functions. eg regressions like https://github.com/NixOS/nixpkgs/pull/179444 could be triggered by new hardening options.

Also we shouldn't merge attrs but instead leverage the module system.

> Instead of [requiring end users to learn and use `lib.mkForce`](https://github.com/NixOS/nixpkgs/pull/267319#discussion_r1407499929)

lib.mkForce should be basic knowledge how to use the module system. If you get an error message with conflicting values, then this already written in the error message.
