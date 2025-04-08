From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: introduce mkSubmoduleAttrsOption
Date: Tue, 08 Apr 2025 14:55:25 +0000
Message-ID: <396742.c2786731813@nixpkgs.nixlore.dev>
In-Reply-To: <396742@nixpkgs.nixlore.dev>
References: <396742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396742#issuecomment-2786731813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit that 7 levels is not super great.

Another benefit of `let` is that it will result in less reformatting. `nixfmt` will happily reindent whole modules when adding a `let` binding. Putting more things into `let`s tends to isolate that phenomenon.



> Avoiding documentation in the style of `blorp.frobnicate(); // frobnicate the blorp` would be nice.

A very real phenomenon, but usually this could be a link to documentation, or the reason why or circumstances under which frobnication is needed. It seems to be a side effecting method, so that definitely needs documentation.



> see also #313412

`deferredModule` would solve the documentation cloning problem and make it more correct. Module system types are functions, not types, and applying the same function twice just isn't great, however idempotent you assume the entire thing to be, but I believe I've already posted a more detailed comment explaining that.
