From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb.adapter: fix debugserver path for darwin
Date: Sat, 15 Mar 2025 20:10:18 +0000
Message-ID: <389979.rc1997280203@nixpkgs.nixlore.dev>
In-Reply-To: <389979.rc1997279333@nixpkgs.nixlore.dev>
References: <389979@nixpkgs.nixlore.dev> <389979.rc1997279333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389979#discussion_r1997280203
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -43,11 +53,13 @@ rustPlatform.buildRustPackage {
> [...]
>    '';
>  
>    patches = [ ./patches/adapter-output-shared_object.patch ];
>  
>    # Tests are linked to liblldb but it is not available here.
>    doCheck = false;
> +
> +  passthru = { inherit lldbServer; };

To pass it to the plugin itself. Currently `lldbServer` is only defined in the `adapter.nix` which is suggested to be installed by, for example, `rustaceanvim` plugin. However, the extension for VSCode itself also uses `lldbServer` and sets up adapter in the `default.nix` with this variable separately.
