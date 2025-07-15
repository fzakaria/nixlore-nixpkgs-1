From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 19:14:59 +0000
Message-ID: <425530.rc2208450668@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208450668
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715191459.Kc_YM8zbs4DuqvFFbaFuN8pl_LeAzHhCeu4YzVamwMI@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # Check what's actually in the source after fetchFromGitHub
> +  postUnpack = ''
> +    echo "=== Checking submodules after fetchFromGitHub ==="
> +    ls -la source/thirdparty/glfw/ || echo "No glfw files"
> +    ls -la source/thirdparty/implot/ || echo "No implot files"
> +    find source/thirdparty -name "*.cpp" | head -5 || echo "No cpp files in thirdparty"
> +  '';

why is this needed?
