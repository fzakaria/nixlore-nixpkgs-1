From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 25 Jun 2025 17:37:16 +0000
Message-ID: <419593.rc2167268071@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2166847849@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2166847849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2167268071
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  # Segfaults?!
> +  disabledTestPaths = [ "test/gui_qt/test_dictionaries_widget.py" ];
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +

If you don't have this, it double-wraps (which is redundant).
