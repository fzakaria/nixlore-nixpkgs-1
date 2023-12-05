From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: unbreak on darwin
Date: Tue, 05 Dec 2023 00:32:31 +0000
Message-ID: <272166.rc1414696368@nixpkgs.nixlore.dev>
In-Reply-To: <272166.patch.3ae74fd1b2c8@nixpkgs.nixlore.dev>
References: <272166@nixpkgs.nixlore.dev> <272166.patch.3ae74fd1b2c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272166#discussion_r1414696368
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -133,6 +133,29 @@ self = stdenv.mkDerivation {
>  
>      ./opencl.patch
>      ./disk_cache-include-dri-driver-path-in-cache-key.patch
> +  ] ++ lib.optionals stdenv.isDarwin [

Note that these patches are not in the mesa main branch yet. I am hopeful, but ultimately we might have to disable darwin again if the patches stop applying and haven't been rebased/upstreamed and nobody puts in the effort to do that.
