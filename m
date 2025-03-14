From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyroveil: init at 2.0.0
Date: Fri, 14 Mar 2025 22:17:33 +0000
Message-ID: <389645.rc1996364731@nixpkgs.nixlore.dev>
In-Reply-To: <389645.patch.68ce2d7cc687@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev> <389645.patch.68ce2d7cc687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645#discussion_r1996364731
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace layer/CMakeLists.txt \
> +    --replace "\''${CMAKE_INSTALL_PREFIX}/\''${CMAKE_INSTALL_LIBDIR}" "\''${CMAKE_INSTALL_FULL_LIBDIR}"
> +  '';
> +
> +  meta = {
> +    description = "Vulkan layer to replace shaders or roundtrip them to workaround driver bugs";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    homepage = "https://github.com/HansKristian-Work/pyroveil";
    maintainers = [ lib.maintainers.dagadtwok ];
```
And you need an entry in maintainer-list.nix
