From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Tue, 26 Aug 2025 12:53:39 +0000
Message-ID: <404946.c3224060807@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3224060807
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the [nixpkgs guidelines](https://github.com/NixOS/nixpkgs/blob/3730d8a308f94996a9ba7c7138ede69c1b9ac4ae/pkgs/by-name/README.md#changing-implicit-attribute-defaults) recommends preserving the `.override` interface.

I'd argue that keeping the override interface is actively bad and suggest to change the nixpkgs guidelines to the contrary.

That's because there are significant changes made about this package's expectations and those should not go unnoticed by someone *overriding these previous expectations*. In a way it's similar to a merge conflict: Both the downstream user via override and the upstream package by pinning a different version make certain changes to *the same thing*. These should not silently be merged *somehow*, but should throw a conflict instead to force the user to make a choice.

Note, that we also remove now unused dependencies without much thought from the overriding interface. These also "break" the downstream user, the user has to adjust. Now, if the package changes from expecting "any foo" to "foo with v1.2.3", that's a significant change for somebody overriding the package to use foo 0.5 or 2.0. It's much better to tell the user the expectation changed than to try to keep their override and then fail in miraculous ways.

TLDR: If the "package function" can't reasonably work with "any foo" (where "any" is at least "the default version"), it should not advertise so.
