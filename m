From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 14:23:29 +0000
Message-ID: <352330.rc1824566757@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1824222891@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1824222891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1824566757
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  version = "1.8.0";
> +  src = fetchFromGitHub {
> +    owner = "mstoeckl";
> +    repo = "swaylock-plugin";
> +    rev = "refs/tags/v${final.version}";
> +    hash = "sha256-Kd6Gqs+YnQu3qKfEeqW5CG38bU2gH2hqjoFEojWa8a4=";
> +  };
> +  pname = "swaylock-plugin";

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes-on-my-pr
That would have been a better reference, clearly such a simple change is no big toil? ;)

So yes, it is not always easy to tell what is a nitpick and what isn't, but simply dismissing it as such, especially `finalAttrs` above, is a bit "I know it better" instead of "I see it differently what are your reasons?".

Some important parts of the link you might have overlooked:
> The people involved in Nixpkgs care about code quality because, once in Nixpkgs, it needs to be maintained for many years to come. It is therefore likely that other people will ask you to do some things in another way or adhere to some standard. [..] It's not always easy to tell which is which and whether the requests are critically important to merging the PR.
> As the PR author, you should still take a look at these as they will often reveal best practices and unwritten rules that usually have good reasons behind them and you may want to incorporate them into your modus operandi.
> Their intent is not to denounce your code, they want your code to be as good as it can be. Through their experience, they may also take notice of a seemingly insignificant issues that have caused significant burden before.
> If you feel some of the requests are unreasonable, out of scope, or merely a matter of personal preference, try to **nicely** remind the reviewers that you may not intend this code to be 100% perfect or that you have different taste in some regards and press them on whether they think that these requests are critical to the PR's success.
> If you are unsure about some change requests, please **ask** reviewers why they requested them. This will usually reveal how important they deem it to be and will help educate you about standards, best practices, unwritten rules aswell as preferences people have and why.

You want to introduce a new package?
Then please follow best practices and patterns including the usual order of elements especially `pname` and `version` to ease the burden on current and future review and maintenance.
Thanks.

And to make it clear, it was your job to ask instead of declaring `nitpicks` or suggesting a PR for a simple ordering or better yet change `nixfmt`..
