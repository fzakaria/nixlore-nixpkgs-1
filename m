From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 22 Jan 2025 19:20:17 +0000
Message-ID: <265771.rc1925846477@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1925846477
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,182 @@
> [...]
> +  preBuild = ''
> +    # build the JS stuff
> +    pnpm build:js
> +
> +    # build the webkit extension
> +    pushd src-tauri/extension_webkit
> +    cmake .
> +    cmake --build . --parallel

This is a bit tricky, as it's not passing arguments to `cmake` that we normally would

I'd recommend putting `cmake` and `ninja` in `nativeBuildInputs`, setting the following, and then running `cmakeConfigurePhase`, `ninjaBuildPhase`, and `ninjaCheckPhase` manually here instead

```
cmakeDir = "src-tauri/extension_webkit";
dontUseCmakeConfigure = true;
dontUseNinjaBuild = true;
dontUseNinjaCheck = true;
dontUseNinjaInstall = true;
```
