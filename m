From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules: Use OUTPUT-FILE arg to COMPILE-FILE instead of faslExt
Date: Tue, 16 Jul 2024 04:55:37 +0000
Message-ID: <317607.c2230020012@nixpkgs.nixlore.dev>
In-Reply-To: <317607@nixpkgs.nixlore.dev>
References: <317607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317607#issuecomment-2230020012
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I learned that "The manner in which a [source file](https://www.lispworks.com/documentation/HyperSpec/Body/26_glo_s.htm#source_file) is distinguished from a [compiled file](https://www.lispworks.com/documentation/HyperSpec/Body/26_glo_c.htm#compiled_file) is [implementation-dependent](https://www.lispworks.com/documentation/HyperSpec/Body/26_glo_i.htm#implementation-dependent)."

In particular, ECL seems to distinguish between fasl/source by pathname-type.

Getting rid of faslExt is still possible by modifying how builder.lisp is subsitituted, but using :output-file (without using compile-file-pathname) for that is not portable.
