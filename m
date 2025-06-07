From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libspiel: init at 1.0.3
Date: Sat, 07 Jun 2025 10:07:53 +0000
Message-ID: <372795.rc2133706824@nixpkgs.nixlore.dev>
In-Reply-To: <372795.patch.3d35bbe185fa@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev> <372795.patch.3d35bbe185fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795#discussion_r2133706824
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speech-provider-piper/package.nix b/pkgs/by-name/sp/speech-provider-piper/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  strictDeps = true;
> +
> +  mesonFlags = [
> +    "-Doffline=true"
> +  ];
> +
> +  env = {
> +    ORT_PREFER_DYNAMIC_LINK = "1";

with these I got ORT to build:

```
    ORT_STRATEGY = "system";
    ORT_LIB_LOCATION = "${onnxruntime}/lib";
    OPENSSL_NO_VENDOR = true;
```
