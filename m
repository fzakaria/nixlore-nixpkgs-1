From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Thu, 12 Sep 2024 14:24:57 +0000
Message-ID: <332758.rc1756981516@nixpkgs.nixlore.dev>
In-Reply-To: <332758.rc1756911914@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev> <332758.rc1756911914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#discussion_r1756981516
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -911,6 +911,14 @@
> [...]
>    };
>  
> +  kulala-nvim = super.kulala-nvim.overrideAttrs {
> +    buildInputs = [ curl ];
> +    postPatch = ''
> +      substituteInPlace lua/kulala/config/init.lua \
> +        --replace 'curl_path = "curl"' 'curl_path = "${lib.getExe curl}"'
> +    '';

It should be:

```nix
passthru = oa.passthru // {
  initLua = ''
    require("kulala.config").set({curl = "${curl}/bin/curl"})
  '';
};
```

But again, how is user supposed to find `passthru.initLua`?
