From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: init at 0.7.0
Date: Mon, 18 Dec 2023 14:53:48 +0000
Message-ID: <275057.rc1430246143@nixpkgs.nixlore.dev>
In-Reply-To: <275057.patch.05e00f63f7c6@nixpkgs.nixlore.dev>
References: <275057@nixpkgs.nixlore.dev> <275057.patch.05e00f63f7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275057#discussion_r1430246143
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +  policies = stdenv.mkDerivation {
> +    inherit src version;
> +    pname = "matrix-authentication-service-policies";
> +    sourceRoot = "source/policies";
> +    nativeBuiltInputs = [ gnumake open-policy-agent ];

```suggestion
    nativeBuiltInputs = [ open-policy-agent ];
```

Isn't gnumake already part of stdenv?
