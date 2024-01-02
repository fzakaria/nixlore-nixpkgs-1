From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: support out-of-tree vhost-user drivers
Date: Tue, 02 Jan 2024 16:22:08 +0000
Message-ID: <277845.rc1439608190@nixpkgs.nixlore.dev>
In-Reply-To: <277845.patch.656df023df76@nixpkgs.nixlore.dev>
References: <277845@nixpkgs.nixlore.dev> <277845.patch.656df023df76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277845#discussion_r1439608190
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/virtiofsd/default.nix b/pkgs/servers/misc/virtiofsd/default.nix
> @@ -21,6 +21,15 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = [ libcap_ng libseccomp ];
>  
> +  postBuild = ''

doesn't really matter, postConfigure would make more sense, as this is something that would be handled in the configure phase of a build system.
