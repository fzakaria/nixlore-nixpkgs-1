From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Thu, 27 Jun 2024 08:37:09 +0000
Message-ID: <322733.rc1656710022@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1655495890@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1655495890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1656710022
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -57,6 +57,11 @@ Don't have multiple changes in one PR, instead split it up into multiple ones.
>  
>  This keeps the conversation focused and has a higher chance of getting merged.
>  
> +### Ensure backwards compatibility
> +
> +`lib` is the effective standard library for Nix, both for Nixpkgs and third-parties.
> +Because of that it's important to make sure that the interface isn't changed in a breaking way.

I suppose the confusion here is about where the "interface" ends. Hyrum's law* does apply to `lib`, so one could conclude that the implementation is also not allowed to change in any observable way.
> \* With a sufficient number of users of an API, it does not matter what you promise in the contract: all observable behaviors of your system will be depended on by somebody.

However, this is now clarified in the exceptions below.
As a reader I can now conclude that it is about the _intended_ interface, and not the technical interface or all observable behaviors.

@infinisil has done a great job at maintaining `lib`, and he always listens to contributors, so I really don't get why the tone changed.
