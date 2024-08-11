From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Sun, 11 Aug 2024 20:52:01 +0000
Message-ID: <318614.c2282886098@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2282886098
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `&` works fine as a separator, tested with https://gist.github.com/SomeoneSerge/80f63f35e60fa7b5e037829b001233a3#file-test-stdenv-nix

This test is written with an array as input, but IIUC the concern is about the string case, which uses the replacement syntax.

> @wolfgangwalther @tie we need a decision on `printf -v`/`concatStringsSepTo`

The reason for appendTo / prependTo / concatTo to use that style is that they need to return an array. We don't need this here.

If there is concern about the error case and silently ignoring that in a subshell... I'd rather see us go back and discuss how to sensibly deal with associative arrays right now and avoid returning an error for good.

I'm currently on vacation and will come back to this PR and the other comments next weekend. Feel free to push to it in the meantime, @SomeoneSerge.
