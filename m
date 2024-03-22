From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Fri, 22 Mar 2024 13:51:44 +0000
Message-ID: <298023.c2015155168@nixpkgs.nixlore.dev>
In-Reply-To: <298023@nixpkgs.nixlore.dev>
References: <298023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298023#issuecomment-2015155168
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, [backends/build_system/utils.py backend build system script](https://github.com/aws/aws-cli/blob/v2/backends/build_system/utils.py) used to check if the installed dependencies meets constraints does only supports simple version numbers (X.Y.Z).

And `2.9.0.post0` version does not parse and the script fails (`2.9.0.post0` is also not semver compliant, and using [PEP-0440 post-release segment is not recommended](https://peps.python.org/pep-0440/#post-releases)).
