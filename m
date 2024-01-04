From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canonicalize-jar: fix and refactor
Date: Thu, 04 Jan 2024 20:05:37 +0000
Message-ID: <278322.c1877692079@nixpkgs.nixlore.dev>
In-Reply-To: <278322@nixpkgs.nixlore.dev>
References: <278322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278322#issuecomment-1877692079
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### using `unzip`
> 
> There is a way to get `unzip` to not think the file is a zipbomb: using the `-FF` flag to create a fixed version of the jar, which can afterwards be unzipped. (It will still prompt because of duplicate files). I didn't go with this one because I am not exactly certain `-FF` will work in every possible case.

Might be a nuclear option, but we could apply [this patch](https://src.fedoraproject.org/rpms/unzip/raw/rawhide/f/unzip-zipbomb-switch.patch) to `unzip`. Fedora does it, and I'm pretty sure some other distros do too.
