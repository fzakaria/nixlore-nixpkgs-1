From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 23:41:08 +0000
Message-ID: <330595.c2336482639@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2336482639
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Only use emacs builtin functions to reduce maintance costs.

If we want to go down that route, we'll have to either get rid of threads, or vendor in some support like semaphores, promises, or maybe a thread pool. Otherwise, elisp threads are too bare bones to be usable.

Since I also like minimalism, I could see the case for doing this as a few callback trees, driven by [process sentinels](https://www.gnu.org/software/emacs/manual/html_node/elisp/Sentinels.html) on download processes.

Still sceptical though, if you've done JS pre-`async`, you know that callback spaghetti is real.
