From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Fri, 15 Nov 2024 10:50:22 +0000
Message-ID: <355669.rc1843583826@nixpkgs.nixlore.dev>
In-Reply-To: <355669.rc1841313078@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.rc1841313078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1843583826
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    (lib.cmakeBool "ENABLE_OPENGL" withOpenGL)
> +    (lib.cmakeBool "ENABLE_LUAJIT" withLuaJIT)
> +    (lib.cmakeBool "ENABLE_DISCORD_RPC" withDiscordRPC)
> +    (lib.cmakeBool "ENABLE_QT_GUI" withQtGui)
> +    (lib.cmakeBool "DISABLE_SSE4" (!sse4Support))
> +    (lib.cmakeBool "ENABLE_LTO" true)
> +    (lib.cmakeBool "USE_SYSTEM_SDL2" true)
> +    # "-DENABLE_TESTS=ON"

They are broken. Won't even compile
```
       > /build/source/tests/shader.cpp: In function 'std::unique_ptr<PICAShader> assembleVertexShader(std::initializer_list<nihstro::InlineAsm>)':
       > /build/source/tests/shader.cpp:35:20: error: 'class PICAShader' has no member named 'finalize'
       >    35 |         newShader->finalize();
       >       |                    ^~~~~~~~
```
