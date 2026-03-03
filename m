From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Tue, 03 Mar 2026 09:13:50 +0000
Message-ID: <406745.rc2877044678@nixpkgs.nixlore.dev>
In-Reply-To: <406745.patch.c2f08a9f944d@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.patch.c2f08a9f944d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2877044678
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitnet/package.nix b/pkgs/by-name/bi/bitnet/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    substituteInPlace setup_env.py \
> +      --replace-fail '    setup_gguf()' "    print('skipped setup_gguf')" \
> +      --replace-fail '    compile()' "    print('skipped compile')" \
> +      --replace-fail '    prepare_model()' "    print('skipped prepare_model')"
> +  '';
> +
> +  preConfigure = ''
> +    python3 ./setup_env.py --hf-repo "${modelName}"

Here we should be able to pass more flags. Following the example above:

```nix
let bitnet = pkgs.bitnet.override {
  modelName = "tiiuae/Falcon-E-1B-Instruct";
  modelRepo = ...;
  setupEnvFlags = ["-qtl2"];
};
in bitnet.model
```
