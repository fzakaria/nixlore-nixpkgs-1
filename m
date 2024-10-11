From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 07:06:28 +0000
Message-ID: <345611.rc1796515765@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1796515765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1670,6 +1670,7 @@ mapAliases {
>    waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
>    wcm = throw "'wcm' has been renamed to/replaced by 'wayfirePlugins.wcm'"; # Add 2023-07-29
>    webkitgtk_5_0 = throw "'webkitgtk_5_0' has been superseded by 'webkitgtk_6_0'"; # Added 2023-02-25
> +  webkitgtk = lib.warn "Explicitly set the ABI version of 'webkitgtk'" webkitgtk_4_0;

Moving it to aliases without getting rid of them from  tree will break eval with `!allowAliases` on the commit. This might be annoying e.g. when bisecting. Either keep the `webkitgtk = webkitgtk_4_0` in `all-packages.nix` in the first commit and change it to aliases in the second one, or squash the commits.
