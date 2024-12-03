From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dt overlay filter globbing
Date: Tue, 03 Dec 2024 13:24:51 +0000
Message-ID: <361336.c2514551499@nixpkgs.nixlore.dev>
In-Reply-To: <361336@nixpkgs.nixlore.dev>
References: <361336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361336#issuecomment-2514551499
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what a good solution is, to be honest. The old solution relied on a bash `"${dtb/$filter/}" == "$dtb"` check, which works in _really_ funky ways.

After thinking on it some more, the old matching seems broken and shouldn't be supported. If I use "bar.dtb" without wildcards, I'd expect it to only match "bar.dtb" instead of also matching anything that contains that pattern, e.g. "foobar.dtb" would also match which is wrong.
