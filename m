From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixosTests: no aliases allowed
Date: Fri, 03 Jan 2025 20:43:02 +0000
Message-ID: <370075.c2569791516@nixpkgs.nixlore.dev>
In-Reply-To: <370075@nixpkgs.nixlore.dev>
References: <370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370075#issuecomment-2569791516
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff LGTM but I'm not so sure about the intent.

I get where you're coming from but I think it'd be confusing behaviour to just have the attribute disappear if the kernel doesn't eval for whatever reason. It's much preferable to eval a test for a certain kernel and then have it blow up in your face stating that it can't eval because the kernel has some issue. 

If you only wanted to eval tests that don't throw, you should just filter that at the NixOS test level.

I think what this mostly comes down to is the question: What's so bad about NixOS tests that (rightfully) don't eval?

What I'd be fine with as an alternative would be a sort of opt-in test eval mode where tests that don't eval are removed.
