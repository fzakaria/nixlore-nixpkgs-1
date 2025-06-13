From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.emoji: init at 0.13.0
Date: Fri, 13 Jun 2025 04:52:28 +0000
Message-ID: <416330.rc2144199903@nixpkgs.nixlore.dev>
In-Reply-To: <416330.rc2144184873@nixpkgs.nixlore.dev>
References: <416330@nixpkgs.nixlore.dev> <416330.rc2144184873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416330#discussion_r2144199903
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/emoji.nix b/pkgs/shells/nushell/plugins/emoji.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoHash = "sha256-BFWFmTQvqJXUZ2bYBsVNt6ErkCAls0R5HMah7VWZcCQ=";
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A nushell plugin that makes finding and printing emojis easy";

Ok, so just so I know for the future, you are saying the `lib.` before those parts is the preferred format? Referencing [here](https://nixos.org/manual/nixpkgs/stable/#var-meta-license).
