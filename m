From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 26 Apr 2025 00:33:26 +0000
Message-ID: <397316.rc2061066206@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2059368645@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2059368645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061066206
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,23 @@
> [...]
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/${runtimeDirectoryName}";
> +  # TODO: follow RFC 42, but we need a libconfuse format first:
> +  #       https://github.com/NixOS/nixpkgs/issues/401565
> +  # Arrays in `libconfuse` look like this: {"Life", "Universe", "Everything"}
> +  # See https://www.nongnu.org/confuse/tutorial-html/ar01s03.html
> +  libconfuseDomains = "{ " + lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.domains) + " }";

Oh, nice! For the record, this isn't exactly correct. This json expression represents a 4 character string: `"${F}"`, whereas in libconfig, that actually evaluates to some env var. The way to represent this in libconfuse is either `'${F}'` or `"\${F}"`.

That said, it's not *worse* than what I was doing, so I've made this change.
