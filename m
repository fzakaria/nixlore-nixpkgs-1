From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sun, 29 Dec 2024 09:18:30 +0000
Message-ID: <368726.rc1899093378@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1899092447@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1899092447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1899093378
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,207 @@
> [...]
> -  dontConfigure = true;
> -  # doCheck is set to false because unit tests currently fail inside the Nix sandbox.
> -  doCheck = false;
> -  doInstallCheck = true;
> +  # Avoid using runtime hacks to help find X11
> +  postPatch = lib.optionalString (appRuntime == "gtk") ''
> +    substituteInPlace src/apprt/gtk/x11.zig \
> +      --replace-warn 'std.DynLib.open("libX11.so");' 'std.DynLib.open("${lib.getLib libX11}/lib/libX11.so");'

Not really sure tbh. It could be the dlopen implementation internally; usually forcing linkage at runtime via `-l` would be enough. I also tried using `-rpath` before this, but no dice

Won't be a problem once https://github.com/ghostty-org/ghostty/pull/3857 gets into a stable tag though ;)
