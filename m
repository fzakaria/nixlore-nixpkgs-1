From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: init at 0.7.0
Date: Tue, 29 Oct 2024 17:23:48 +0000
Message-ID: <351974.rc1821268023@nixpkgs.nixlore.dev>
In-Reply-To: <351974.patch.d8aa5f4178aa@nixpkgs.nixlore.dev>
References: <351974@nixpkgs.nixlore.dev> <351974.patch.d8aa5f4178aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351974#discussion_r1821268023
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  env = {
> +    PROTOC = "${protobuf}/bin/protoc";
> +    # requires features: sync_unsafe_cell, unbounded_shifts, let_chains, ip
> +    RUSTC_BOOTSTRAP = 1;
> +  };
> +
> +  doCheck = false; # test failed
> +

```suggestion
  doInstallCheck = true;
  versionCheckProgramArg = "--version";

  nativeInstallCheckInputs = [ versionCheckHook ];

```
