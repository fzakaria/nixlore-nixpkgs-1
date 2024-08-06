From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 06 Aug 2024 04:11:34 +0000
Message-ID: <323927.c2270345032@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2270345032
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > tree-sitter not supported on python3.12
> 
> @Sigmanificient, I do see Python 3.12 Linux wheels on the [tree-sitter 0.12.3 PyPI downloads](https://pypi.org/project/tree-sitter/0.21.3/#files) page – this is the tree-sitter version which Aider 0.47.1 requires.

The problem is that aider depends on `tree-sitter-languges` which depends on `tree-sitter` 0.21 which still depends on distutils. My PR fixed that and enabled the build there. But now the build is prevent on 3.12 by the current build of tensorflow in nixpkgs. There are versions of it that support 3.12 but it's not yet packaged.

Until that is updated, this will need to be pinned to 3.11 as mentioned
