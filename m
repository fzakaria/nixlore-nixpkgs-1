From: "alirezamirsepassi" <alirezamirsepassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpredis: improve optional feature overrides
Date: Wed, 23 Oct 2024 21:05:01 +0000
Message-ID: <350791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350791
X-GitHub-Login: alirezamirsepassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

the current phpredis implementation lacks the arguments (override) to use the options that are defined [here](https://github.com/phpredis/phpredis/blob/6.0.2/config.m4)

I'm mostly interested in `--enable-redis-igbinary`, `--enable-redis-zstd` and `enable-redis-lz4`, but quite frankly I don't have the proper knowledge to add them. I already tried the below but I was not able to make it work.

```
internalDeps = with php.extensions; [ session igbinary ];
configureFlags = [ "--enable-redis-igbinary" ];
```
```
> checking for igbinary includes... configure: error: Cannot find igbinary.h
```

I didn't give `memcached` a try, but the same concept applies here as well. You can give `enable-memcached-igbinary` a try with it.

**Metadata**

* homepage URL: https://github.com/phpredis/phpredis
* source URL: https://github.com/phpredis/phpredis
* license: php30
* platforms: unix, linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350791
