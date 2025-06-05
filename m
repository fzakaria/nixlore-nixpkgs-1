From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Thu, 05 Jun 2025 15:52:11 +0000
Message-ID: <412863.c2945073522@nixpkgs.nixlore.dev>
In-Reply-To: <412863@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#issuecomment-2945073522
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am so sorry. I must've been mistaken. I was wrong about `pyproject = true;`:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

> * `pyproject`: Whether the pyproject format should be used. As all other formats
  are deprecated, you are recommended to set this to `true`. When you do so,
  `pypaBuildHook` will be used, and you can add the required build dependencies
  from `build-system.requires` to `build-system`. Note that the pyproject
  format falls back to using `setuptools`, so you can use `pyproject = true`
  even if the package only has a `setup.py`. When set to `false`, you can
  use the existing [hooks](#setup-hooks) or provide your own logic to build the
  package. This can be useful for packages that don't support the pyproject
  format. When unset, the legacy `setuptools` hooks are used for backwards
  compatibility.

It will definitely work when unset, so it doesn't entirely matter. But apparently the best practice isn't to only set it when needed, it should almost always be set, but it just isn't a default yet. They did set a [`pyproject.toml`](https://github.com/facebook/pyrefly/blob/main/pyrefly/pyproject.toml) upstream, so I guess it should be set after all.

Sorry for the confusion and the extra work, was just trying to do a thorough review, but I kinda achieved the opposite of what I wanted. I am new here, so I still make a bunch of mistakes.

That being said, I see no reason why this could not get merged in its current state. The behaviour is the same whether it's set or not, because it's using maturin anyways, so it doesn't reach the setuptools fallback codepath.
