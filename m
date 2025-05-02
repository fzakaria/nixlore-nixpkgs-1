From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hieroglyph: fix build failure
Date: Fri, 02 May 2025 23:46:53 +0000
Message-ID: <403481.c2848284788@nixpkgs.nixlore.dev>
In-Reply-To: <403481@nixpkgs.nixlore.dev>
References: <403481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403481#issuecomment-2848284788
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, I have it working save for an error when rendering without a source document:

```sh
      File "/nix/store/zc7z3i8bf1rqnaa6cybf8z4f556dapga-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/builders/html/__init__.py", line 1228, in handle_page
        raise ThemeError(msg) from exc
    sphinx.errors.ThemeError: An error happened in rendering the page genindex.
    Reason: UndefinedError("'style' is undefined")
```

This may be an instance of https://github.com/nyergler/hieroglyph/issues/175

There's no clear fix at this time. 

I'm going to open this for merging. If someone uses it and has an issue, I'll surely hear about it. 

P.S. Thanks for the testing instructions.
