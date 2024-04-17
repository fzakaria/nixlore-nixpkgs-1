From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Wed, 17 Apr 2024 09:13:48 +0000
Message-ID: <300797.c2060784552@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2060784552
X-GitHub-Login: alejandro-colomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Don't know if `man` allows for file names to differ from entries it contains.
> > > 
> > > 
> > > I'm not sure if I understand what you say. Can you reword?
> > 
> > 
> > Does `man 2 _Exit` always have to imply `_Exit.2` file name? Or is there a way to encode an indirection that would allow having a different file name?
> 
> Hmmm. There's a way.
> 
> **If** man(7) cannot find a file with that name (ignoring case), it will try to find a page with that name by looking at the `NAME` sections of each page.
> 
> So you will need to store both pages with dummy file names, such as `_exit_lowercase_dummy.2` and `_exit_uppercase_dummy.2`, and then, it will work.
> 
> See an experiment:
> 
> ```
> alx@debian:~/tmp/man$ ls
> foo.7  qwe.7
> alx@debian:~/tmp/man$ cat foo.7 
> .TH bar 7 today experiment
> .SH Name
> baz
> \-
> Store a page with a different file name
> alx@debian:~/tmp/man$ cat qwe.7 
> .TH Bar 7 today experiment
> .SH Name
> Baz
> \-
> Store a page with a different file name
> alx@debian:~/tmp/man$ sudo cp * /usr/local/man/man7
> alx@debian:~/tmp/man$ sudo mandb >/dev/null
> Updating index cache for path `/usr/local/man/man7'. Wait...done.
> alx@debian:~/tmp/man$ man 7 bar | cat
> No manual entry for bar in section 7
> alx@debian:~/tmp/man$ man 7 baz | cat
> bar(7)              Miscellaneous Information Manual             bar(7)
> 
> Name
>      baz - Store a page with a different file name
> 
> experiment                       today                           bar(7)
> alx@debian:~/tmp/man$ man 7 Baz | cat
> Bar(7)              Miscellaneous Information Manual             Bar(7)
> 
> Name
>      Baz - Store a page with a different file name
> 
> experiment                       today                           Bar(7)
> ```
> 
> But if you store a page with the name `baz.7` or `baZ.7` or anything like that, it will have preference always.

However, there's a caveat: `man _exit.2` or `man '_exit(2)'` will not work.  See in my example:

```
$ man Baz.7 | cat
No manual entry for Baz.7
$ man 'Baz(7)' | cat
No manual entry for Baz(7)
```

And with real pages, both syntaxes work:

```
$ man printf.3 | head -n1
printf(3)               Library Functions Manual              printf(3)
$ man 'printf(3)' | head -n1
printf(3)               Library Functions Manual              printf(3)
```
