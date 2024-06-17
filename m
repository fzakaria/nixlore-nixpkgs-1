From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: fix build on FreeBSD
Date: Mon, 17 Jun 2024 06:45:57 +0000
Message-ID: <318172.r2122005817@nixpkgs.nixlore.dev>
In-Reply-To: <318172@nixpkgs.nixlore.dev>
References: <318172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318172#pullrequestreview-2122005817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'd rather see you adding lines like
```c
int feenableexcept(int excepts);
```
into one of the headers.  I think this particular function should be OK without a declaration visible at call site, but this flag is global and can lead to subtle *runtime* breakages, e.g. see https://stackoverflow.com/a/437763/587396
