From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: version 0.38.3 fails to build
Date: Wed, 05 Mar 2025 20:21:58 +0000
Message-ID: <387345.c2701981502@nixpkgs.nixlore.dev>
In-Reply-To: <387345@nixpkgs.nixlore.dev>
References: <387345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387345#issuecomment-2701981502
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant tests:

1
```
 FAIL   Term escaping
	--- T310-emacs.62.expected	2025-03-05 20:08:21.982067107 +0000
	+++ T310-emacs.62.output	2025-03-05 20:08:21.982067107 +0000
	@@ -1 +1,2 @@
	-("\"\"" "abc`~!@#$%^&*-=_+123" "\"(abc\"" "\")abc\"" "\"\"\"abc\"" "\"xyz\"" "\"“xyz”\"")
	+("\"\"" "abc`~!@#$%^&*-=_+123" "\"(abc\"" "\")abc\"" "\"\"\"abc\""
	+ "\"xyz\"" "\"“xyz”\"")
```2
```
 FAIL   notmuch-show: before-tag-hook is run, variables are defined
	--- T315-emacs-tagging.8.expected	2025-03-05 20:08:25.820106669 +0000
	+++ T315-emacs-tagging.8.output	2025-03-05 20:08:25.820106669 +0000
	@@ -1,2 +1,4 @@
	-(("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com" "-activate-hook")
	- ("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com" "+activate-hook"))
	+(("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com"
	+  "-activate-hook")
	+ ("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com"
	+  "+activate-hook"))
```3
```
 FAIL   notmuch-show: after-tag-hook is run, variables are defined
	--- T315-emacs-tagging.9.expected	2025-03-05 20:08:25.873107216 +0000
	+++ T315-emacs-tagging.9.output	2025-03-05 20:08:25.873107216 +0000
	@@ -1,2 +1,4 @@
	-(("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com" "-activate-hook")
	- ("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com" "+activate-hook"))
	+(("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com"
	+  "-activate-hook")
	+ ("id:ddd65cda0911171950o4eea4389v86de9525e46052d3@mail.gmail.com"
	+  "+activate-hook"))
```
