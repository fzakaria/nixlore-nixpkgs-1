From: "chitochi" <chitochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-chickadee: init at 0.10.0
Date: Thu, 21 Dec 2023 03:13:12 +0000
Message-ID: <275493.c1865416328@nixpkgs.nixlore.dev>
In-Reply-To: <275493@nixpkgs.nixlore.dev>
References: <275493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275493#issuecomment-1865416328
X-GitHub-Login: chitochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am indeed using wayland. :o

Here is the code that throw an error:
```scheme
;; Try to link against multiple library possibilities, such as the
;; absolute file name discovered by ./configure or by searching the
;; library load path as a fallback method.  Useful when distributing
;; relocatable builds.
(define (dynamic-link* names)
  (let loop ((names* names))
    (match names*
      (()
       (error "could not find library" names))
      ((name . rest)
       (or (false-if-exception (dynamic-link name))
           (loop rest))))))
```
Could it be that the absolute file name discovered by `./configure` is only valid on my machine? I guess that it's not possible because it's a store path so it should be the same everywhere?

For example, here is the `./configure` output concerning `libmpg123`:
```
checking for libmpg123... yes
checking mpg123 library path... /nix/store/0n44jsihyh8fvff9bfw358xmb2dz0a4k-mpg123-1.32.3/lib
```

I am trying to reproduce the issue on my machine. :s
