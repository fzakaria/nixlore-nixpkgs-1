From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lisp-modules: mass updates - including new quicklisp dist
Date: Sun, 20 Oct 2024 22:31:24 +0000
Message-ID: <349892.c2425261540@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892#issuecomment-2425261540
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes... it seems a bug in upstream quicklisp, which we haven't handled.

can you check as well?

```
mv ~/quicklisp ~/_quicklisp
wget https://beta.quicklisp.org/quicklisp.lisp
sbcl
(load "quicklisp.lisp")
(quicklisp-quickstart:install)
(ql:quickload "cl-quil")
...
debugger invoked on a SB-KERNEL::CONTROL-STACK-EXHAUSTED
```
