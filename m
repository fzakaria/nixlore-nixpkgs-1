From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Wed, 14 May 2025 07:09:01 +0000
Message-ID: <406685.c2878966494@nixpkgs.nixlore.dev>
In-Reply-To: <406685@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#issuecomment-2878966494
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to flesh the manual section out a bit more, as currently it is effectively just a blank page to put the generated docs. Ideally, the various `treefmt.*` functions would have docs and examples, although I'm hesitant to increase the scope of this PR by writing loads of documentation.
>
> I don't see a good way to include options in the nix doc-comments or include doc-comments in the manual. Maybe the doc-comments should just link to the manual?

I've come up with something locally that includes the function's reference docs in the manual via `nixdoc`.

To support `nixdoc`, 17fefd7f14d686ceda54c215cc7590eec6a533e6 needs to be re-worked to move all three functions into one file.

That's because `nixdoc` generates one manual section per input file. Additionally, it relies on functions being within a plain attrset (or any -> attrs) file. It can't document things defined within more complex expressions.

Screenshot

![image](https://github.com/user-attachments/assets/aadc4d29-b436-486f-99bb-21a0dba4c3dc)

Local changes compared to this PR's current state: https://github.com/MattSturgeon/nixpkgs/compare/ae0e31481bea242c234de3e88f22e54d00c3d60a...95e93c5d06905c9ce5f3bc40b57fa59d09efa510

I need to think about whether to include that in this PR... The alternative is dropping the docs-related stuff from this PR and starting a follow-up PR that adds function docs and option docs in one go.
