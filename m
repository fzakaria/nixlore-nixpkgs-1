From: "jasonjckn" <jasonjckn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 18 Apr 2025 06:47:59 +0000
Message-ID: <395169.c2814692123@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2814692123
X-GitHub-Login: jasonjckn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also affects emacs-lsp-booster

only because it depends on emacs in its test phase. 
here's a temporary workaround 

```
    (emacs-lsp-booster.overrideAttrs (old:
      {
        doCheck = false;
        nativeCheckInputs = [];
      }
    ))

```
