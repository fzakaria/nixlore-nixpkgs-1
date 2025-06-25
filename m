From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 25 Jun 2025 16:14:29 +0000
Message-ID: <419593.rc2167110174@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2166847849@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2166847849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2167110174
X-GitHub-Login: Pandapip1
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

I intentionally removed it. For some reason, it caused plover to not be able to find some stuff and it crashed on startup. I'll try again though.
