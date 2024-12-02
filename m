From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Mon, 02 Dec 2024 02:41:34 +0000
Message-ID: <343340.rc1865151515@nixpkgs.nixlore.dev>
In-Reply-To: <343340.rc1865002076@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.rc1865002076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1865151515
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "qhexedit2";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-qg8dyXwAsTVSx85Ad7UYhr4d1aTRG9QbvC0uyOMcY8g=";
> +  };
> +
> +  postPatch = ''
> +    # Replace QPallete::Background with QPallete::Window in all files
> +    find . -type f -exec sed -i 's/QPalette::Background/QPalette::Window/g' {} +

I'd argue that sed's syntax isn't readable for the average nixpkgs reviewer. In my opinion, comments that explain what code does are acceptable if that code is not immediately self-evident. You could make the argument that the code should be more readable, but in this case that comes with the cost of not having parallelism, or significantly increased code size.

Regardless, your comment stating that I should explain why the replacement is made is correct, and I will do so.
