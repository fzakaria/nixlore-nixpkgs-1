From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 26 Aug 2024 06:41:33 +0000
Message-ID: <335666.c2309447569@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2309447569
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @tie do you see any problem with that approach?
> 
> It treats an array with a single element that is an empty string as empty 😅 

Yes, that's on purpose to not introduce a breaking change.

> Note that the code above also allows using _arrays_ as default values, e.g.
> 
> ```shell
> concatToVar flagsArray defaultArray='( --foo --bar --baz )'
> ```

Interesting. I have only found one use-case, so far, the autoreconf hook. I might look into this later (travelling this week).
