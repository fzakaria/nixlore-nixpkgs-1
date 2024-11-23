From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Sat, 23 Nov 2024 16:14:30 +0000
Message-ID: <320396.rc1855219337@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1853639162@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1853639162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1855219337
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/share/applications
> +    sed "s|PREFIX|$out|" linux/cwtch.template.desktop >$out/share/applications/cwtch.desktop
> +  '';
> +
> +  meta = {
> +    description = "A decentralized, privacy-preserving, multi-party messaging app";
> +    homepage = "https://cwtch.im/";
> +    changelog = "https://cwtch.im/changelog/";

The link is dead, so I've updated it to the new location.

However, the description of the `changelog` meta attribute ("A link or a list of links to the location of Changelog for a package. A link may use expansion to refer to the correct changelog version. Example: `"https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}"`") implies to me that pointing to the current version is not mandatory, and so I'm inclined to do it only if it's trivial.
