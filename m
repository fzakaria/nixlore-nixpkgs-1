From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `NIX_CFLAGS_COMPILE` and `NIX_LDFLAGS` heavy flag multiplication (up to x5 clones per flag) due to setup-hooks.
Date: Tue, 17 Dec 2024 10:56:35 +0000
Message-ID: <364984.c2548142956@nixpkgs.nixlore.dev>
In-Reply-To: <364984@nixpkgs.nixlore.dev>
References: <364984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364984#issuecomment-2548142956
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I have been working on a PR for the past few days, main idea is that at the point where the setup-hooks append flags, we become aware of the newly appended flags as an atom. At this point we can search the relevant var for matches and avoid appending if they are already present. Doing this post-hook is not possible because it's not easy to distinguish single flags vs flag sets (eg `-isystem` may be recognized as a single flag).
One place where this is especially annoying is when mangling all `post_role` variables. This uses the appended string env vars so distinguishing between flags is not possible, we would need to maintain and use corresponding associated array helper-vars for each in order for this to be done properly. 

All of this is a bit tricky to get right especially if we want to abstract this away using dedicated helpers because bash is a terrible medium to maintaing a proper c/c++ build model through env variables, many flag sets contain spaces/quotes and dealing with all of the bash string rules is tricky. 

Do you have any suggestions on how to best approach this issue? I can also post my PR and get some discussion going over there. I am at a point where I get a huge reduction of duplicate flags but when building huge overlays I get some issues with some packages, probably something wrong with my append/prepend helpers.

Maybe another approach like taking advantage of gcc itself to deduplicate the flags would be better.
