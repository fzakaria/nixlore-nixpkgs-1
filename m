From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 13 Dec 2023 16:01:29 +0000
Message-ID: <273935.c1854205051@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854205051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned in discussions with @piegamesde in earlier threads, I'm open to the idea of adding such checks to the module system `types`. Conceptually they are checks on the output of the type, and normally they don't have to run because `merge` has the responsibility to return a correct instance of the output type.
> cc @infinisil wdyt?

I think that could work. The types of the module system don't seem to be specific to the module system, so it could make sense to make them usable outside of it. It should be properly verified in some way though. Assuming we have some `type.deepCheck value` that implements that, it should return the same result as `lib.modules.mergeDefinitions [ ... ] type [ { value = value; } ]`. Ideally `deepCheck` should give equally good error messages and share as much code as possible.
