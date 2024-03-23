From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 11:52:07 +0000
Message-ID: <298088.rc1536620590@nixpkgs.nixlore.dev>
In-Reply-To: <298088.rc1536619887@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.rc1536619887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536620590
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace package.json \
> +      --replace-warn "npx -y esbuild" "esbuild"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/opcua-commander \
> +      --prefix PATH : "${lib.makeBinPath [nodejs]}"
> +  '';

yeah, but if `nodejs` is not in `PATH`, the application fails to connect to any OPC-UA server with:
```
using nodejs crypto (native)
Some package version(s) failed!
TypeError: Cannot read properties of undefined (reading 'version')
    at check_nodejs (/nix/store/2q4wxc9zh580yxmxjjw7vciqh3v2kbkw-opcua-commander-0.37.0/lib/node_modules/opcua-commander/bin/bundle.js:97497:75)
    at /nix/store/2q4wxc9zh580yxmxjjw7vciqh3v2kbkw-opcua-commander-0.37.0/lib/node_modules/opcua-commander/bin/bundle.js:97524:3
```
this only happens when trying to connect to a server with the endpoint flag (the --help does work however) for example:
`./result/bin/opcua-commander -e opc.tcp://192.168.0.5:4840`
will throw the error
