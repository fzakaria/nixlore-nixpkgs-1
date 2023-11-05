From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Sun, 05 Nov 2023 07:41:27 +0000
Message-ID: <261732.c1793663312@nixpkgs.nixlore.dev>
In-Reply-To: <261732@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#issuecomment-1793663312
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason I can't switch from sources to filesets yet:

I want to be able to do, essentially: `src = fileset.difference ./. ./generated.o`, where generated.o is some generated file that may or may not exist in my development tree, but that shouldn't be input to the derivation.  This is not currently possible, because filesets require all files to exist.  So there needs to be a way to filter a fileset that doesn't require the files in the negative set to exist.
