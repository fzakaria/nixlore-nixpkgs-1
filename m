From: "chitochi" <chitochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-chickadee: init at 0.10.0
Date: Thu, 21 Dec 2023 20:30:19 +0000
Message-ID: <275493.c1866892506@nixpkgs.nixlore.dev>
In-Reply-To: <275493@nixpkgs.nixlore.dev>
References: <275493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275493#issuecomment-1866892506
X-GitHub-Login: chitochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a clue! :tada:
Here:
```scheme
(define-library-name %libmpg123
  ("@MPG123_LIBDIR@/libmpg123")
  ("libmpg123"))
```
I believe Chickadee is expecting a `libmpg123` folder, but I looked in the store and in the store it's just `lib`!

I am learning how to fix this, probably some kind of search and replace. :smile:

EDIT: I think I am wrong here and the libmpg123 part is not a directory but the name of the `.so` to load. :sob:
