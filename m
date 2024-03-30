From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Sat, 30 Mar 2024 19:14:53 +0000
Message-ID: <290808.c2028446589@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-2028446589
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, that zip error is misleading. It seems when an error occurs the build tries to update or delete support/src.zip and fails to do so.
Investigating the [make file the error pointed to](https://github.com/corretto/corretto-11/blob/develop/make/lib/Lib-java.base.gmk) I noticed several missing dependencies.
I've added them and the build advanced a little.
The current error mentions a problem building libjimage.diz. It seems the dependency for that should come included with the zulu package. So maybe it's just a configuration problem?

[Most recent build log](https://gist.github.com/pcasaretto/b53825ef807f683abcd419a1cc67d0ba)
