From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm: Remove withPlugins
Date: Fri, 13 Sep 2024 12:01:23 +0000
Message-ID: <340510.c2348787724@nixpkgs.nixlore.dev>
In-Reply-To: <340510@nixpkgs.nixlore.dev>
References: <340510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340510#issuecomment-2348787724
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My migration in case anyone hits the same error as I did after this change:

```
Error: 'claude-3.5-sonnet' is not a known model
```

What I had before in my `configuration.nix` was:

```
(llm.withPlugins [(callPackage ./llm-claude-3.nix {})])
```

where `llm-claude-3.nix` is a `python3.pkgs.buildPythonApplication`. To migrate, I changed the former to

```
  (python3.withPackages (py: [
    py.llm
    (callPackage ./llm-claude-3.nix {})
  ]))
```

and, importantly, the latter to `python3.pkgs.buildPythonPackage`.

Without Application->Package change, my code got built, but I was getting the model not found error.
