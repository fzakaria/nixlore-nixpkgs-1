From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.clipboard: init at 0.104.0
Date: Fri, 13 Jun 2025 04:42:23 +0000
Message-ID: <416333.rc2144191429@nixpkgs.nixlore.dev>
In-Reply-To: <416333.patch.f8a0d0c5c913@nixpkgs.nixlore.dev>
References: <416333@nixpkgs.nixlore.dev> <416333.patch.f8a0d0c5c913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416333#discussion_r2144191429
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/clipboard.nix b/pkgs/shells/nushell/plugins/clipboard.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
> +  cargoBuildFlags = [ "--features use-wayland" ]; # Needed on wayland, will still be compatable with x11
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A nushell plugin for interacting with the clipboard";

`with lib;` is needed for licenses, maintainers, and platforms. Was it's removal intentional? Description change seems from to me.
