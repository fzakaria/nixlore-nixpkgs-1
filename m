From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Tue, 30 Jul 2024 18:12:57 +0000
Message-ID: <331085.c2258929551@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2258929551
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Main point

Tidying is a needed and necessary job. Following on from @piegamesde's philosophical point, humans do better work when non-essential details are removed from view, and inactive code is as non-essential as it gets. Yet the work of tidying often turns into toil. If a tool helps with this goal, it's helping us bridge between two good aims which otherwise would be in tension.

## Case 1️⃣ 

Removing the `with` seems straightforwardly good. Why leave odd-looking superstructure in place for the future? Let the future re-add it when needed. This tool is called tidy. Let it do the work of tidying without complexity of extra rules.

## Case 2️⃣ 

On this specific case: why should every aliases file re-implement a similar function? Extract the helper to some more relevant location, then use it when needed.

On the general case, if there's some social expectation when editing a file, having a comment seems like the right place to land that, and having code inside that comment is no bad thing. The most important thing is to communicate the social expectation. Don't just comment out code and leave the social expectation of what to do with that code out, please!

## Case 3️⃣ 

I feel quite complicated about this case. Behavior that "lights up" if you pass an argument that's not in the parameters (as shown by `functionArgs`) is pretty spooky, especially if it's several layers deep (triggered inside of a ` // args` block, for instance).

In Python, I advocate avoiding `**kwargs` for similar reasons. It's too hard to document what's needed and what's not. If you have a choice, use simple parameter passing. The extra glue code required to pass through parameters is worth the documentation effort, in my estimation.

On the other hand, we live in a complicated world in nixpkgs, and it's quite certainly the case that there will _of necessity_ be action at a distance as two orthogonal features are combined together. The use of `@args` and `...` may be necessary to combine those features! And the subtlety of the example, where a default was made ineffective through code removal, makes me believe that this may be an example of only "[mostly dead](https://www.youtube.com/watch?v=xbE8E1ez97M)" code.
