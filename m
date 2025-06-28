From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorcode: 0.6.12 -> 0.7.4
Date: Sat, 28 Jun 2025 17:01:41 +0000
Message-ID: <420770.rc2173431588@nixpkgs.nixlore.dev>
In-Reply-To: <420770.patch.36c44da00537@nixpkgs.nixlore.dev>
References: <420770@nixpkgs.nixlore.dev> <420770.patch.36c44da00537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420770#discussion_r2173431588
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -27,6 +27,11 @@ vimUtils.buildVimPlugin {
>      cp -r ../lua .
>    '';
>  
> +  nvimSkipModule = [
> +    # module 'codecompanion.config' not found
> +    "vectorcode.integrations.codecompanion.query_tool"

I think we started to add all optional dependencies to `checkInputs`
