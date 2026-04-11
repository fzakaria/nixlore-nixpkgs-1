From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sat, 11 Apr 2026 12:40:08 +0000
Message-ID: <370444.c4229437216@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4229437216
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more note along the lines of Johannes', also concerning <https://github.com/NixOS/nixpkgs/pull/506343>: these projects help automate e.g. how we use sops-nix to provision & manage secrets, but I haven't seen us ask, in the context of these rfcs, any security people if that's how we _should_ be managing secrets...

On 11 April 2026 10:27:43 UTC, Johannes Kirschbauer ***@***.***> wrote:
>hsjobeki left a comment (NixOS/nixpkgs#370444)
>
>As one of the [main contributors to Clan](https://git.clan.lol/clan/clan-core/activity/contributors), where this system originated, I want to share some concerns that I think are worth resolving before upstreaming.
>
>I agree with Kiara's flags. One of the unresolved core issues is that the system introduces an impure evaluation feedback loop: `evaluate → generate → filesystem state → evaluate`. This creates subtle correctness problems that we haven't formally solved in Clan yet. The current Clan implementation works because of strict operational conventions, not because the underlying model is provably correct.
>
>We neither formally specified under which constraints the model is correct nor solved the base model. Lots of open architectural questions in the Clan issue tracker at git.clan.lol that are directly relevant here.
>
>I'm currently working on a larger refactor of this system in Clan to address some of them. I'd consider Clan's current state an early-stage exploration of the concept. Valuable for surfacing the design space, but not yet mature enough for I would recommend upstreaming into nixpkgs. Doing so now risks calcifying an architecture we know has unresolved problems, which would make it significantly harder to fix later.
>
>If you're interested in collaboration, best to reach me via Matrix.
>
