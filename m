From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmsman: only build helmsman subPackage
Date: Tue, 12 Nov 2024 18:17:36 +0000
Message-ID: <355293.c2471252121@nixpkgs.nixlore.dev>
In-Reply-To: <355293@nixpkgs.nixlore.dev>
References: <355293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355293#issuecomment-2471252121
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do not prefix PATH with kubernetes-helm, for the same reason in [#144863 (comment)](https://github.com/NixOS/nixpkgs/pull/144863#issuecomment-962461533), this will make it unable to use helm plugins, such as `helm-diff`.
> 
> You can instead use something like:
> 
> ```
> let
>   my-helm = pkgs.wrapHelm pkgs.kubernetes-helm {
>     plugins = with pkgs.kubernetes-helmPlugins; [
>       helm-diff
>     ];
>   };
>   my-helmsman = pkgs.runCommandNoCC "helmsman" { buildInputs = [ pkgs.makeWrapper ]; } ''
>     makeWrapper ${pkgs.helmsman}/bin/helmsman $out/bin/helmsman \
>       --prefix PATH : ${pkgs.lib.makeBinPath [ my-helm ]}
>   '';
> in
>   my-helmsman
> ```
> 
> or simply install `kubernetes-helm` in `$PATH`.

Thanks @azuwis for pointing this out. Its too bad there isnt a better way to incorporate `helm` and its plugins in the `PATH`.

I fixed up the PR and the description to include the remaining changes.
