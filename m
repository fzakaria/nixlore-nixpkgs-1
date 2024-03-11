From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 11 Mar 2024 19:43:43 +0000
Message-ID: <290808.c1989298129@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1989298129
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is taming this part of the configure phase https://github.com/corretto/corretto-11/blob/22d3ba74941d48a775ef44c69e1a8e92d099cb8e/make/autoconf/basic.m4#L241-L308
[This line](https://github.com/corretto/corretto-8/blob/0a957903b18a59bc1e1d87f5512a326cff017c66/common/autoconf/toolchain.m4#L327) in particular seems troublesome because it checks for a very specific path that I think will get included via clang wrapper headers.
Can we use something like `substituteInPlace` to get rid of it?
