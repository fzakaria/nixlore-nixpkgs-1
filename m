From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyssim: modernize
Date: Fri, 04 Apr 2025 07:13:02 +0000
Message-ID: <395720.c2777745324@nixpkgs.nixlore.dev>
In-Reply-To: <395720@nixpkgs.nixlore.dev>
References: <395720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395720#issuecomment-2777745324
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I had another look, and while the readme doesn't talk about it at all, it does provide value as a library.
The general policy for pkgs/by-name and python-modules is:

1. If it is usable as a library, it goes in python-modules
2. If it is also usable as an application, a wrapper is added in pkgs/by-name
3. If it is only usable as an application, it goes in pkgs/by-name

The reason is that libraries need to be built for all Python variants, as you observed.

So the proper solution would be to add this to pkgs/by-name/py/pyssim:
```
{ python3Packages }:

python3Packages.toPythonApplication python3Packages.pyssim
```
