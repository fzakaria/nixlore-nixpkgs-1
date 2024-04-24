From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Wed, 24 Apr 2024 04:14:12 +0000
Message-ID: <271307.c2073991104@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2073991104
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, I'd be happy to!

I could use a little clarification on the intention behind the predicate args you listed. Also... do we need all of those? Or could we scope it down to a minimal set?

I think a minimal set would be:

```nix
recurseInto = { name, components, ... }: ... /*bool*/;
includeFile = { name, components, type,  ... }: ... /*bool*/;
```

I'm assuming that `components` is a list of all the path segments, and all those other predicate args could be implemented in terms of `components` if needed/desired.

Also, I do wonder if "components" is the best name. It makes sense to me, but maybe "pathComponents", "pathSegments" or "pathParts" could be more clear and less generic.
