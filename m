From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Thu, 03 Apr 2025 17:48:26 +0000
Message-ID: <395169.c2776522920@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2776522920
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround is to use `(emacs.override { withNativeCompilation = false; })` instead.

That worked for me but took me a while to figure out where to put this. It goes where the package is listed, so if using home manager:

```
  home.packages = with pkgs; [
    # Workaround https://github.com/NixOS/nixpkgs/issues/395169
    (emacs30.override { withNativeCompilation = false; })
  ];
```
