From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.djangorestframework: 3.14.0 -> 3.15.1
Date: Fri, 31 May 2024 11:05:59 +0000
Message-ID: <315187.c2141788506@nixpkgs.nixlore.dev>
In-Reply-To: <315187@nixpkgs.nixlore.dev>
References: <315187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315187#issuecomment-2141788506
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

django-dynamic-preferences build fails with Python 3.12 because its tests require distutils which has been removed in Python 3.12.

The failure is not related to this PR so I don’t think it should block the merge. If we’d like to keep the package available on Python 3.12 I suggest we just disable its tests on this specific version until it’s fixed upstream:

```nix
{
  pythonImportsCheck = [ "dynamic_preferences" ];
  doCheck = pythonOlder "3.12";
}
```
