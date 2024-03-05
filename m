From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: install shell completion
Date: Tue, 05 Mar 2024 21:22:04 +0000
Message-ID: <292467.rc1513515787@nixpkgs.nixlore.dev>
In-Reply-To: <292467.rc1513421179@nixpkgs.nixlore.dev>
References: <292467@nixpkgs.nixlore.dev> <292467.rc1513421179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292467#discussion_r1513515787
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
> @@ -73,6 +76,25 @@ buildPythonApplication rec {
>        --replace "oci==2.78.0" "oci"
>    '';
> 
> +  postInstall = ''
> +    # Similar to the gcloud CLI
> +    cat >oci.zsh <<EOF
> +    #compdef oci

This is a special tag required for auto-loading

https://zsh.sourceforge.io/Doc/Release/Completion-System.html#index-completion-system_002c-autoloaded-functions
