From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Mon, 01 Jul 2024 11:54:06 +0000
Message-ID: <268378.rc1660935096@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1660629560@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1660629560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1660935096
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(os.path.dirname(os.path.realpath(__file__)), "temp")' '"${tempPath}"'
> +    substituteInPlace $out/folder_paths.py --replace 'os.path.join(os.path.dirname(os.path.realpath(__file__)), "user")' '"${userPath}"'
> +    runHook postInstall
> +  '';
> +
> +  # outputs = ["" "extra_model_paths.yaml" "inputs" "outputs"];
> +
> +  meta = with lib; {

Technically yes, however, the trend is to avoid prepending set with `with ...`. This is confusing static analysis tools and LSPs.
