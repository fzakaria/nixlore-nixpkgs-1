From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 19:18:21 +0000
Message-ID: <425530.rc2208455762@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208455762
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715191821.qXIUgQTvKGrp3hk4lWNQA8EPxoObJ-yMAk97WzNRC6k@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    ls -la source/thirdparty/implot/ || echo "No implot files"
> +    find source/thirdparty -name "*.cpp" | head -5 || echo "No cpp files in thirdparty"
> +  '';
> +
> +  # The project uses cmake internally for building the C++ parts
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "dearpygui" ];

I think this gets run automatically, see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L347-L350).

Not 100% sure though
