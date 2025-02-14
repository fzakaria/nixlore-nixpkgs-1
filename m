From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Fri, 14 Feb 2025 15:37:45 +0000
Message-ID: <382050.c2659651067@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2659651067
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems at least `dulwich` is required at runtime: https://github.com/mbr/simplekv/blob/48657ce36f1a85c6716a2cca4adbcb67919ef1b6/simplekv/git.py#L5-L6

And according to https://github.com/mbr/simplekv/blob/master/docs/changes.rst `six` is no longer required (but I do see one test using it: https://github.com/mbr/simplekv/blob/48657ce36f1a85c6716a2cca4adbcb67919ef1b6/tests/test_hmac.py#L9)

So I guess, `dulwich` stays in `dependencies`, the rest back to `*checkInputs`.
