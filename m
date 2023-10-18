From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 18 Oct 2023 22:40:48 +0000
Message-ID: <261150.c1769513575@nixpkgs.nixlore.dev>
In-Reply-To: <261150@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#issuecomment-1769513575
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is python used internally in libfive, or is libfive supposed to be used as a python package? If the latter, please consider the following:
> 
> Convert libfive to a python module using `toPythonModule` and add the converted package to `pkgs/top-level/python-packages.nix`

The answer to this is both. Libfive Python bindings should be usable outside of the `libfive-studio` application, and it can be built with either Guile, Python, or both. I think the best option is to default to including both languages.
