From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Sun, 01 Dec 2024 20:12:21 +0000
Message-ID: <343340.rc1865002076@nixpkgs.nixlore.dev>
In-Reply-To: <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1865002076
X-GitHub-Login: wolfgangwalther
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

The comment is not really helpful. We can see from `sed` that this replacement is made - the question is: Why? The comment should explain the why.
