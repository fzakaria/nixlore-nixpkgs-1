From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: not reproducible
Date: Fri, 29 Dec 2023 04:01:59 +0000
Message-ID: <276440.c1871711651@nixpkgs.nixlore.dev>
In-Reply-To: <276440@nixpkgs.nixlore.dev>
References: <276440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276440#issuecomment-1871711651
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your hunch seems correct. I believe the nondeterminism comes from [this method used to merge parallel data structures](https://github.com/sphinx-doc/sphinx/blob/bc74a6223caa72c39b8ccad3f17202dcb098c918/sphinx/domains/python.py#L1546C23-L1553). The output of that merge is used to generate the `objects.inv` file from our diff. This method doesn't handle duplicates at all, and it even contains the comment "XXX: check duplicates?" (lol, lmao). I'll write up an issue for the Sphinx folks once I have some more solid evidence.
