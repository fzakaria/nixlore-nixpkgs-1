From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: add evaluation warning when using perl stc
Date: Thu, 24 Oct 2024 14:53:50 +0000
Message-ID: <350945.rc1815164811@nixpkgs.nixlore.dev>
In-Reply-To: <350945.rc1815025196@nixpkgs.nixlore.dev>
References: <350945@nixpkgs.nixlore.dev> <350945.rc1815025196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350945#discussion_r1815164811
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -36,6 +42,14 @@ in
>  
>    config = lib.mkMerge [
>      (lib.mkIf (config.system.switch.enable && !config.system.switch.enableNg) {
> +      warnings = [
> +        ''
> +          The Perl implementation of switch-to-configuration will be deprecated
> +          and removed in a future release of NixOS. Please migrate to the newer
> +          implementation by setting `system.switch.enableNg = true`.

Still hoping for a release note change :) Also it might be a good idea to just tell people to *remove* their `enableNg` setting, as we’d hope to remove the option too and it can only be `false` if people are explicitly setting it to be so.
