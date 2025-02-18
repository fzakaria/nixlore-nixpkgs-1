From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ghidra: init
Date: Tue, 18 Feb 2025 08:35:24 +0000
Message-ID: <375831.rc1959287502@nixpkgs.nixlore.dev>
In-Reply-To: <375831.patch.6a3f025e54d8@nixpkgs.nixlore.dev>
References: <375831@nixpkgs.nixlore.dev> <375831.patch.6a3f025e54d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375831#discussion_r1959287502
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ghidra.nix b/nixos/modules/programs/ghidra.nix
> @@ -0,0 +1,47 @@
> [...]
> +  cfg = config.programs.ghidra;
> +in
> +{
> +  options.programs.ghidra = {
> +    enable = lib.mkEnableOption "Ghidra, a software reverse engineering (SRE) suite of tools";
> +
> +    gdb = lib.mkOption {
> +      default = false;

Since this is the only significant thing this module does, should not just make it the default?

```suggestion
      default = true;
```
