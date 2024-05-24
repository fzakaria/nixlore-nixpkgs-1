From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: fix build with musl 1.2.5
Date: Fri, 24 May 2024 12:11:16 +0000
Message-ID: <313936.c2129381448@nixpkgs.nixlore.dev>
In-Reply-To: <313936@nixpkgs.nixlore.dev>
References: <313936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313936#issuecomment-2129381448
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll need https://github.com/md-raid-utilities/mdadm/pull/14 or we'll get segfaults at runtime:

```
Monitor.c: In function ‘Monitor’:
Monitor.c:257:34: warning: implicit declaration of function ‘basename’ [-Wimplicit-function-declaration]
  257 |                                  basename(mdlist->devname));
      |                                  ^~~~~~~~
```
