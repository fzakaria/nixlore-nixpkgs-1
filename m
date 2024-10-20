From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Sun, 20 Oct 2024 19:04:14 +0000
Message-ID: <347284.rc1807923745@nixpkgs.nixlore.dev>
In-Reply-To: <347284.rc1807920295@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.rc1807920295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1807923745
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

This is the SHA of the vscode submodule. I'll have to check if this is truly needed in our case. A SHA is used during `vtsls` build but I suspect it's just used to skip applying patches every time.
