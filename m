From: "Nowaaru" <Nowaaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix module options should no longer be lazily evaluated alongside a user's configuration.
Date: Sat, 30 Mar 2024 17:48:41 +0000
Message-ID: <297749.c2028372131@nixpkgs.nixlore.dev>
In-Reply-To: <297749@nixpkgs.nixlore.dev>
References: <297749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297749#issuecomment-2028372131
X-GitHub-Login: Nowaaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still would like for the proposed alternative to be looked into if strictly evaluating *one* field is a problem. Might be more beneficial anyway:

>  When evaluating an invalid function where the problem is directly tied to a passed argument, Nix should point out the troublesome argument instead of outputting a generic (effectively) trace-less error message.

You might be inclined to say that Nix already does this, but that is **not** the case from what I see. Nix highlights the closure in which the problem occurred. I'm asking for a "what" is causing the problem, not a "where" is the problem.

On the same topic, I've just had another problem where changing one module led to another module breaking and I had no clue where the problem was. I had to scroll through [**37** functions in order to find anything that could help me](https://github.com/NixOS/nixpkgs/files/14812820/message.txt).

Thus, I would also appreciate if some were to consider translating back source paths. If you encounter a situation where the location of the error is ambiguous, you only get a store path and the line inside of the file in the store path.

> It contains valuable information, as also pointed out by \@nbp, but hidden in plain sight. It's time to implement https://github.com/NixOS/nix/issues/7553

Hey! I notice that [this](https://github.com/NixOS/nix/pull/10305) had been merged. Is there any way for me to take advantage of this in the way that the mentioned issue suggests? I'd love for my traces to *finally* follow the principle of "less is more."
