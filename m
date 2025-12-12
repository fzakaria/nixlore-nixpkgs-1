From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Fri, 12 Dec 2025 08:34:47 +0000
Message-ID: <411517.c3645483616@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#issuecomment-3645483616
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd I agree with most of what you said except:

> in general i don't really like the use of pre* post* hooks (postPatch here) in nixpkgs cause i think those are meant to be used in downstream deps for overriding, and maintaining substituteInPlace is not as intuitive as overriding cohttp to an earlier version so that the package can compile without modification

the `post*` and `pre*` hooks serve exactly the purpose if you want the default behavior of the respective phase but do additional steps before or after the default phase. It's not only reserved for people who consume the package and override. A common pattern to then extend a hook is to use `oldAttrs` e.g. `postPatch = oldAttrs.postPatch or "" + "<other stuff post patch>"` when you use `overrideAttrs`.

I'm going to address other things you mentioned as soon as I find some time.

I would try to bump other packages to newer versions too that depend on `cohttp` maybe that will resolve most issues.
The question is whether I should put all of these bumps collectively in this PR or do you think it would be better to have one PR per bump. I guess latter would help to get things merged faster.
