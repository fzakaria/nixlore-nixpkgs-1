From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wrapcco: init at 0.1.3
Date: Wed, 05 Mar 2025 21:51:47 +0000
Message-ID: <385673.c2702162937@nixpkgs.nixlore.dev>
In-Reply-To: <385673@nixpkgs.nixlore.dev>
References: <385673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385673#issuecomment-2702162937
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello !

> Regarding the missing tests, I'm not sure why Address review feedback, Address review feedback.passthru.tests.. tests are not progressing. Could you help clarify what I might be missing?

The best practice when it comes to python is to explicitly mention if there are no test (`doCheck = false; # No tests available`), however in your project (https://github.com/H3cth0r/wrapc.co), tests are available.
Therefore, I would try to add something like:

```nix
  nativeCheckInputs = [
    pytestCheckHook
  ];
  pythonImportsCheck = [ "wrapcco" ];
```

> Additionally, should I proceed with creating a new PR following the correct commit procedure?

No there's no need, you can do it within this branch and force push the result.

Also, make sure that:

1. This PR should only contain 2 commits. One commit for adding you in the maintainers list, one for adding the package.
2. Fix the commit message and the typo in the package name
3. Fix the PR title
