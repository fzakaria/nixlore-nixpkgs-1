From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sat, 30 Mar 2024 21:46:52 +0000
Message-ID: <299986.c2028476410@nixpkgs.nixlore.dev>
In-Reply-To: <299986@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#issuecomment-2028476410
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 Noted.

> you seem to have turned a few file-header comments into doc comments, and it's not clear how or if these should be rendered into the manual

We have the tools to render them in the manual currently. see e.g.:
https://nixos.org/manual/nixpkgs/stable/#sec-functions-library-strings
-> "String manipulation functions." 

This stems from the "file header" of  `lib/strings.nix`.
 
For 2. see my (draft) PR: https://github.com/nix-community/nixdoc/pull/114

Yes, markdown has bad support when being inlined but i feel like this is something we have to deal with. Since [rfc74](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md) all nix documentation is markdown. And since [rfc145](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) all doc-comments are markdown.

We still need to decide which comments are doc-comments which is the fair point you got here.

> overuse of individual function doc comments can lead to lower quality documentation that never explains the operation of the library as a whole.

Doc-comments explain individual functions or attributes or pieces of code that are user facing APIs. They are not meant to explain the whole library or abstract concepts. If that is missing then we need to write it. And this might not be something a doc-comment can do for you.
