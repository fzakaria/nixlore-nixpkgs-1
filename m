From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb.adapter: fix LLDB_DEBUGSERVER_PATH for darwin
Date: Sat, 08 Mar 2025 20:55:54 +0000
Message-ID: <388192.rc1986153593@nixpkgs.nixlore.dev>
In-Reply-To: <388192.patch.d304789e99df@nixpkgs.nixlore.dev>
References: <388192@nixpkgs.nixlore.dev> <388192.patch.d304789e99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388192#discussion_r1986153593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -9,9 +9,19 @@
> [...]
> +      "/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver"
> +    else
> +      "${lldb.out}/bin/lldb-server";
> +in
>  rustPlatform.buildRustPackage {
>    pname = "${pname}-adapter";
> -  inherit version src;
> +  inherit version src lldbServer;

We should put lldbServer in passthru but otherwise LGTM
