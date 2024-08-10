From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tabby (ai coding assistant) segmentation fault
Date: Sat, 10 Aug 2024 03:51:42 +0000
Message-ID: <333538.c2278965837@nixpkgs.nixlore.dev>
In-Reply-To: <333538@nixpkgs.nixlore.dev>
References: <333538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333538#issuecomment-2278965837
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not surprised, it’s broken from updates to llama-cpp. And on 0.13 (or 0.12)
tabby changed from linking with llama-cpp to running llama-cpp as a sub
process which I haven’t incorporated into the nix package yet so this is
the likely reason for the seg faults.

Apologies about this being broken, I haven’t had the time to fix it yet;
never imagined that the build would break so often considering tabby was a
rust binary.

On Fri, Aug 9, 2024 at 17:42 Carlo Nucera ***@***.***> wrote:

> Describe the bug
>
> When trying this command tabby segfaults:
>
> $ tabby serve --model TabbyML/StarCoder-1B
> 2024-08-09T21:36:29.342833Z  INFO tabby::serve: crates/tabby/src/serve.rs:116: Starting server, this might take a few minutes...
> Segmentation fault (core dumped)
>
> Steps To Reproduce
>
> I have a flake-based system. I tried installing tabby with the following
> variants:
>
> tabby
>
> (tabby.override { acceleration = "cuda"; })
>
> ((tabby.override { acceleration = "cuda"; }).overrideAttrs (oldAttrs: rec {
>   version = "0.15.0";
> }))
>
> (tabby.overrideAttrs (oldAttrs: rec {
>   version = "0.15.0";
> }))
>
> All lead to segmentation fault.
> Expected behavior
>
> I'd like to avoid the segfault. Any suggestion on debugging?
> Notify maintainers
>
> @ghthor <https://github.com/ghthor>
> Metadata
>
> Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.
>
> $ nix run nixpkgs#nix-info -- -m - system: `"x86_64-linux"` - host os: `Linux 5.10.215, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd` - multi-user?: `yes` - sandbox: `yes` - version: `nix-env (Nix) 2.18.2` - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
>
> ------------------------------
>
> Add a 👍 reaction
> <https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/>
> to issues you find important
> <https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc>
> .
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/333538>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABHEKQPAPKHS6BXLXQL6OTZQUZSTAVCNFSM6AAAAABMJFTJWSVHI2DSMVQWIX3LMV43ASLTON2WKOZSGQ2TQNRZHE2DQNQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
