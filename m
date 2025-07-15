From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 20:49:12 +0000
Message-ID: <425530.rc2208642467@nixpkgs.nixlore.dev>
In-Reply-To: <425530.rc2208455762@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.rc2208455762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208642467
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I always include `pythonImportsCheck` in my Python packet declarations, and no one has complained about it so far. To be honest, I don't find the explanation ‘I think this gets run automatically’ particularly reassuring. I want to leave it in.
