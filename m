From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sun, 27 Apr 2025 12:25:17 +0000
Message-ID: <397316.rc2062614375@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2061269753@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2061269753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2062614375
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,27 @@
> [...]
> +  # TODO: follow RFC 42, but we need a libconfuse format first:
> +  #       https://github.com/NixOS/nixpkgs/issues/401565
> +  # Arrays in `libconfuse` look like this: {"Life", "Universe", "Everything"}
> +  # See https://www.nongnu.org/confuse/tutorial-html/ar01s03.html.
> +  #
> +  # Note: We're using `builtins.toJSON` to escape strings, but JSON strings
> +  # don't have exactly the same semantics as libconfuse strings. For example,
> +  # "${F}" gets treated as an env var reference, see above issue for details.

> my current leaning is that the "promise" of the nixos module system is that string options make it to the underlying program "unmodified". That is, if a user of some nixos module wants to pass the 4 character string `"${F}"` to a program, they should be able to do that without any knowledge of the fact that the program actually interprets this as a libconfuse string under the hood.

Hm, I'm unsure how I feel about that.

Perhaps we should be having this debate on https://github.com/NixOS/nixpkgs/issues/401565, but IMO using the module system shouldn't _necessarily_ mean you don't need to know _anything_ about the underlying thing you are configuring.

For example, `(pkgs.formats.libconfuse {}).type`'s description will be something like `"libconfuse config"`; so we already have a leaky abstraction in that users are informed the option should be defined as something that can be serialised as libconfuse config.

I could be persuaded either way, but currently I think the simplest approach both for us and users would be for us to treat env-var references as part of the string, and allow users to manage whether or not they should be escaped themselves.
