From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 2021.11.30 -> 0.44, run tests, rename from symbiyosys
Date: Mon, 19 Aug 2024 20:35:06 +0000
Message-ID: <335464.rc1722319938@nixpkgs.nixlore.dev>
In-Reply-To: <335464.patch.d8c6613d55b2@nixpkgs.nixlore.dev>
References: <335464@nixpkgs.nixlore.dev> <335464.patch.d8c6613d55b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335464#discussion_r1722319938
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    aiger
> +  ];
> +  checkPhase = "make test";
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "yosys-(\d\.\d)"

```suggestion
      "yosys-([0-9].*)"
```

testing this took a while due to the issue fixed in https://github.com/Mic92/nix-update/pull/269
