From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flip the default value of `ignoreCompilationError` to `false` for Emacs package
Date: Thu, 05 Sep 2024 19:14:41 +0000
Message-ID: <335442.c2332461269@nixpkgs.nixlore.dev>
In-Reply-To: <335442@nixpkgs.nixlore.dev>
References: <335442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335442#issuecomment-2332461269
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, I have gone through all affected packages.  There are several causes such as needing a writable HOME and errors in elisp code.

A large part of them is caused by dependencies of optional parts.  Even though MELPA suggests creating separated packages for optional parts which have their own dependencies, package authors may not want to do that due to maintenance burden or backward compatibility.

How should we deal with these optional dependencies in Nixpkgs?  I think it is a good idea to add missing optional dependencies because the increased closure size is very small.  Another option is to make those packages ignore compilation errors.  WDYH?
