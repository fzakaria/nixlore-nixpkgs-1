From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-vtsls: init at 2025-04-27
Date: Wed, 07 May 2025 15:34:29 +0000
Message-ID: <404942.rc2077933808@nixpkgs.nixlore.dev>
In-Reply-To: <404942.patch.f810f8bfd431@nixpkgs.nixlore.dev>
References: <404942@nixpkgs.nixlore.dev> <404942.patch.f810f8bfd431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404942#discussion_r2077933808
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2591,6 +2594,30 @@ in
> [...]
> +        '';
> +    in
> +    {
> +      buildInputs = [ vtsls ];
> +
> +      postPatch = ''
> +        substituteInPlace lsp/vtsls.lua \
> +          --replace-fail '${source_cmd}' '${target_cmd}'

```suggestion
          --replace-fail \
            'local cmd = { "vtsls",' \
            'local cmd = { "${lib.getExe vtsls}",'
```
Alternatively, you could just set `runtimeDeps = [ vtsls ];`.
