From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNodePackage: enable strictDeps, unbreak some packages on Darwin
Date: Wed, 21 May 2025 02:37:28 +0000
Message-ID: <362151.c2896354830@nixpkgs.nixlore.dev>
In-Reply-To: <362151@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151#issuecomment-2896354830
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this change breaks patching `#!/usr/bin/env node` shebangs.

I noticed this specifically with prettier, but I assume this affects other packages too:

```shell
> nix run github:NixOS/nixpkgs/57691be8dc0de2509611580dfadfe996c821c3f8#nodePackages.prettier -- --version
3.5.3

> nix run github:NixOS/nixpkgs/fafd227ba6aa76b5dea6a6e070dd9eea497edbb2#nodePackages.prettier -- --version
/usr/bin/env: ‘node’: No such file or directory
```
