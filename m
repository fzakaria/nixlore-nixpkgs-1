From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpl3550cdw: init at 1.0.2-0
Date: Fri, 27 Dec 2024 23:46:38 +0000
Message-ID: <368205.rc1898752421@nixpkgs.nixlore.dev>
In-Reply-To: <368205.patch.f233c4508394@nixpkgs.nixlore.dev>
References: <368205@nixpkgs.nixlore.dev> <368205.patch.f233c4508394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368205#discussion_r1898752421
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpl3550cdw/package.nix b/pkgs/by-name/cu/cups-brother-dcpl3550cdw/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      --set LD_PRELOAD "${pkgsi686Linux.libredirect}/lib/libredirect.so" \
> +      --set NIX_REDIRECTS /opt=$out/opt
> +    wrapProgram $out/opt/brother/Printers/${model}/lpd/br${model}filter \
> +      --set LD_PRELOAD "${pkgsi686Linux.libredirect}/lib/libredirect.so" \
> +      --set NIX_REDIRECTS /opt=$out/opt
> +  '';
> +
> +  meta = with lib; {

`with lib` is deprecated #208242
