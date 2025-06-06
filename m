From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.hcl: init at 0.104.1
Date: Fri, 06 Jun 2025 12:12:59 +0000
Message-ID: <414407.rc2132083289@nixpkgs.nixlore.dev>
In-Reply-To: <414407.patch.cc43028aa6ec@nixpkgs.nixlore.dev>
References: <414407@nixpkgs.nixlore.dev> <414407.patch.cc43028aa6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414407#discussion_r2132083289
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
> +  cargoBuildFlags = [ "--package nu_plugin_hcl" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A nushell plugin for parsing Hashicorp Configuration Language files";

```suggestion
    description = "Nushell plugin for parsing Hashicorp Configuration Language files";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
