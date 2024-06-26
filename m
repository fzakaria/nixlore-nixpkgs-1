From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Wed, 26 Jun 2024 23:17:20 +0000
Message-ID: <322733.rc1655625108@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1655495890@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1655495890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1655625108
X-GitHub-Login: Ericson2314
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

I think some parts more are more stable, and some parts are less stable (`lib.system`!), and actually it might be less contentious to skip straight to @infinisil's longer term goal of splitting out `lib` from Nixpkgs.

The `lib.system` part would have to stay behind in Nixpkgs, which is good! The remainder, living in the separate, much smaller repo, would naturally be subject to more scrutiny, which is also good!
