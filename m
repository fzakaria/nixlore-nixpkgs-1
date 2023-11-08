From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 06:21:48 +0000
Message-ID: <265935.c1801163639@nixpkgs.nixlore.dev>
In-Reply-To: <265935@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#issuecomment-1801163639
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't understand why that was deleted if this emergency PR is just trying to fix Darwin.

It wasn’t deleted. It was moved. If I added the condition for clang 16 after the existing one, `NIX_CFLAGS_COMPILE` wouldn’t have `-Wno-unused-command-line-argument` when building gfortran7 on a clang 16 platform like Darwin.
