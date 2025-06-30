From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 06:40:43 +0000
Message-ID: <411958.c3017980499@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3017980499
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have went ahead and added support for new curl/numa/uring dependencies:

```
postgresql> checking whether to build with liburing support... yes
postgresql> checking for liburing... yes
postgresql> checking whether to build with libcurl support... yes
postgresql> checking for libcurl >= 7.61.0... yes
postgresql> checking whether to build with libnuma support... yes
postgresql> checking for numa_available in -lnuma... yes
postgresql> checking for numa... yes
```

## curl

Curl can be optionally disabled by setting curlSupport to false. It currently seems to enable support for OAuth auth methods, and I believe some users may want to easily disable the HTTP functionality.

> Add support for the OAuth authentication method (Jacob Champion, Daniel Gustafsson, Thomas Munro) §
> 
> This adds an "oauth" authentication method to pg_hba.conf, libpq OAuth options, a server variable oauth_validator_libraries to load token validation libraries, and a configure flag --with-libcurl to add the required compile-time libraries.

https://www.postgresql.org/docs/18/release-18.html

## numa

Increases cooperation with NUMA systems. Only available on Linux.

> Add configure option --with-libnuma to enable NUMA awareness (Jakub Wartak, Bertrand Drouvot) § § §
> 
> The function pg_numa_available() reports on NUMA awareness, and system views pg_shmem_allocations_numa and pg_buffercache_numa which report on shared memory distribution across NUMA nodes.

https://www.postgresql.org/docs/18/release-18.html

## uring

Better AIO performance on Linux.

https://www.phoronix.com/news/PostgreSQL-Lands-IO_uring
