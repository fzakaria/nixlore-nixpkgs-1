From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.idea-community
Date: Mon, 23 Dec 2024 10:09:12 +0000
Message-ID: <367486.c2559358270@nixpkgs.nixlore.dev>
In-Reply-To: <367486@nixpkgs.nixlore.dev>
References: <367486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367486#issuecomment-2559358270
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be caused by https://github.com/NixOS/nixpkgs/pull/365991.

bisect log
```
git bisect start
# status: waiting for both good and bad commits
# bad: [d70bd19e0a38ad4790d3913bf08fcbfc9eeca507] Revert "netpbm: 11.8.1 -> 11.8.2" (#366656)
git bisect bad d70bd19e0a38ad4790d3913bf08fcbfc9eeca507
# status: waiting for good commit(s), bad commit known
# good: [d3c42f187194c26d9f0309a8ecc469d6c878ce33] python312Packages.llama-index-core: 0.12.4 -> 0.12.5 (#364487)
git bisect good d3c42f187194c26d9f0309a8ecc469d6c878ce33
# good: [923e00d5df2d7826ca7e352cf1273732c6698705] quiet: init at 2.3.2
git bisect good 923e00d5df2d7826ca7e352cf1273732c6698705
# good: [76b5d1a44757832f13d4bf745c693c0fcae222c1] vinegar: init at 1.7.8 (#347630)
git bisect good 76b5d1a44757832f13d4bf745c693c0fcae222c1
# bad: [6689dc140bdde140fd13540e9e445ce208f40337] terraform-providers.opentelekomcloud: 1.36.26 -> 1.36.27 (#366209)
git bisect bad 6689dc140bdde140fd13540e9e445ce208f40337
# bad: [3b444db677b88c0279200b385c14b933fa4d1422] anytype: 0.43.4 -> 0.43.8 (#358206)
git bisect bad 3b444db677b88c0279200b385c14b933fa4d1422
# bad: [f502f8e9800e7881367ec2bfac1ecf9453aefec7] discordchatexporter-desktop: init at 2.44 (#353864)
git bisect bad f502f8e9800e7881367ec2bfac1ecf9453aefec7
# good: [f413dfe0d8549e98fee681ef27401e59109decee] pocketbase: 0.23.4 -> 0.23.9 (#366117)
git bisect good f413dfe0d8549e98fee681ef27401e59109decee
# bad: [d312358898ebbed48057ff14b29318eccc92af2c] elasticsearchPlugins.analysis-smartcn: init at 7.17.16 (#343320)
git bisect bad d312358898ebbed48057ff14b29318eccc92af2c
# bad: [b9893cde3505efe1d2747b12b6d23f9008ee9d58] vscode-extensions.mongodb.mongodb-vscode: 1.10.0 -> 1.11.0 (#366430)
git bisect bad b9893cde3505efe1d2747b12b6d23f9008ee9d58
# bad: [2566617407ce9e219d878fbe765df6027d75a891] kotlin: 2.0.21 -> 2.1.0 (#365991)
git bisect bad 2566617407ce9e219d878fbe765df6027d75a891
# bad: [592adf3dafce44f7fea073e7552996911f9cab35] kotlin: 2.0.21 -> 2.1.0
git bisect bad 592adf3dafce44f7fea073e7552996911f9cab35
# first bad commit: [592adf3dafce44f7fea073e7552996911f9cab35] kotlin: 2.0.21 -> 2.1.0
```
