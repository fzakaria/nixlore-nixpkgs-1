From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Wed, 23 Oct 2024 18:48:09 +0000
Message-ID: <347284.rc1813356688@nixpkgs.nixlore.dev>
In-Reply-To: <347284.rc1807920295@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.rc1807920295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1813356688
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    # During build vtsls needs a working git installation.
> +    git config --global user.name nixbld
> +    git config --global user.email nixbld@example.com
> +
> +    # This is the sha for submodule packages/service/vscode. Unsure if there's a
> +    # better way to get this.
> +    echo "65d85f4cd0b4220fe8bb494898e001c7ad20e59b" > ./packages/service/HEAD

Seems like using a dummy sha works just fine. Requires less patching of the build steps.
