From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-provided systemd hardening options are prone to cause problems for downstream users
Date: Tue, 28 Nov 2023 14:30:07 +0000
Message-ID: <270637.c1829955543@nixpkgs.nixlore.dev>
In-Reply-To: <270637@nixpkgs.nixlore.dev>
References: <270637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270637#issuecomment-1829955543
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or one could use groups/building blocks of hardening options. Anything fs related could be merged in with `// reccomendedFsHardeningFlags`. With this paradigm, yours would be `allTheFlags // { butNotThisOne = false; }`.

The struggle is that it would be difficult add new flags to `allTheFlags`, since the nixosTests does not cover everything
