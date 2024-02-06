From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tectonic: wrap with a correct --web-bundle
Date: Tue, 06 Feb 2024 08:21:38 +0000
Message-ID: <286615.rc1479378145@nixpkgs.nixlore.dev>
In-Reply-To: <286615.patch.771e06e9eedb@nixpkgs.nixlore.dev>
References: <286615@nixpkgs.nixlore.dev> <286615.patch.771e06e9eedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286615#discussion_r1479378145
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -1,41 +1,43 @@
> [...]
> -    # complete, and as of currently, upstream hasn't even reviewed it, or
> -    # commented on the idea.
> +    # Pin the version of the online TeX bundle that Tectonic's developer
> +    # distribute, so that the `biber` version and the `biblatex` version
> +    # distributed from there are compatible.
>      #
>      # Note also that upstream has announced that they will put less time and
>      # energy for the project:

Now that we match the biber version and the biblatex version by ourselves, we can be less apologetic regarding this issue, so I'd suggest writing instead of all this text:

```suggestion
    # Upstream is updating it's online TeX bundle slower then
    # https://github.com/plk/biber . That's why we match here the `bundleURL`
    # version with that of `biber-for-tectonic`. See also upstream discussion:
    #
    # https://github.com/tectonic-typesetting/tectonic/discussions/1122
