From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sat, 28 Oct 2023 20:34:52 +0000
Message-ID: <263744.rc1375318943@nixpkgs.nixlore.dev>
In-Reply-To: <263744.rc1375318177@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.rc1375318177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1375318943
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -224,12 +224,23 @@ in
> [...]
> +        #
> +        # This value being lower than the current NixOS release does NOT mean your system is
> +        # out of date, out of support, or vulnerable.
> +        #
> +        # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
> +        # and migrated your data accordingly.
> +        #
> +        # For more information, see `man configuration.nix`.

1. I get the problem, but I think "initial install" can be misread mostly the same way. I can't really think of a good way to phrase this to make it clear we mean "the first version of this _install_" without using "install" is a noun, which is confusing.

2. Yes, that was the idea. I think I like your version, though "application data" is technically never created by NixOS, it's created by applications - but that's nitpicky and not relevant to the target audience for this comment.

3. Originally it was intro, 3 points, see also. Now it's 4 points (with number 3 being added on suggestion from @tejing), and I think this is also my upper limit for how many points it should have. I'd like to condense it more, but I think more points that are punchier individually is better than less points that don't hit as hard.

4. No particular reason, I think it just got lost in the sauce. I'll put it back.
