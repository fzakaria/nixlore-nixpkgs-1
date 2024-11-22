From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix install names on Darwin
Date: Fri, 22 Nov 2024 07:48:35 +0000
Message-ID: <358079.c2493086973@nixpkgs.nixlore.dev>
In-Reply-To: <358079@nixpkgs.nixlore.dev>
References: <358079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358079#issuecomment-2493086973
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carlocab I think you fixed this problem on the wrong branch, as far as I can see here on `master` the change I made in https://github.com/NixOS/nixpkgs/pull/357951 is already present. So the existing package derivation should work.

On the other hand, in 24.05 it does not work.

In the 24.05 branch, as far as I can see, there is [extensive use of `install_name_tool`](https://github.com/NixOS/nixpkgs/pull/357951/files#diff-40ac918cf775f09faa89e523da8791d9b5175f38cb3a0b5784e8aa81f33b2005R139).

So I think this PR indeed improves the future compatibility of this derivation, but is not solving https://github.com/NixOS/nixpkgs/issues/355377
