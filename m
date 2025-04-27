From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sun, 27 Apr 2025 21:33:32 +0000
Message-ID: <397316.rc2062727026@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2061269753@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2061269753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2062727026
X-GitHub-Login: jfly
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

I've added a pointer back to this conversation. I'm going to mark this resolved so we can hopefully get this PR merged up as is!
