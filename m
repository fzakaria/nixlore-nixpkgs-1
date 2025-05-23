From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Fri, 23 May 2025 11:51:10 +0000
Message-ID: <409968.r2864142455@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#pullrequestreview-2864142455
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems to apply to all packages, so I'll put the feedback here:

`disabled = pythonOlder "3.11";` won't do anything, as we target 3.12 and 3.13, so this will always be false.

`src = fetchPypi` should first be attempted with `src = fetchFromGitHub`, as many packages dont include their tests. 

`propagatedBuildInputs = [ ... ];` should be `depedencies = [ ... ];`

`doCheck = true;` does nothing here due to
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L389
If you are trying to run unittests / pytest, then import `pytestCheckHook` and use it in `nativeCheckInputs = [ pytestCheckHook ];`
