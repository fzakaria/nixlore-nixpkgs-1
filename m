From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Tue, 09 Sep 2025 21:01:15 +0000
Message-ID: <369860.c3272253886@nixpkgs.nixlore.dev>
In-Reply-To: <369860@nixpkgs.nixlore.dev>
References: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860#issuecomment-3272253886
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may be the lesser of two evils, but just FYI I expect that if you add any ["system"](https://pre-commit.com/#system) type hooks, they'll end up with access to python 3.12 since that's what's in the wrapper. Probably the appropriate behavior is that the system hook sees whatever is in the devshell, python 3.13 in this case.
