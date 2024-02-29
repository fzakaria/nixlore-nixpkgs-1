From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 29 Feb 2024 07:16:59 +0000
Message-ID: <292144.rc1507112338@nixpkgs.nixlore.dev>
In-Reply-To: <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1507112338
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.1.6";
> +  cli = "chainsaw";
> +
> +  src = fetchFromGitHub {
> +    owner = "kyverno";
> +    repo = "chainsaw";
> +    rev = "v${version}";
> +    hash = "sha256-14swkcv70qn1ka0pb3za9a4r15shm1aw93by2k3b1kx3qdar1bcs";

When running
```sh
nix run nixpkgs#nixpkgs-review -- pr --post-result 292144
```

 I get the error
 ```
 invalid SRI hash '14swkcv70qn1ka0pb3za9a4r15shm1aw93by2k3b1kx3qdar1bcs'
 ```

And when running
```sh
nix-prefetch-url "https://github.com/kyverno/chainsaw/archive/v0.1.6.tar.gz" \
| xargs nix hash to-sri --type 256
```

 I get a different (see suggestion below) `hash`:
```suggestion
    hash = "sha256-v71qAJSpnbHd+jkPkR34IVNvwWLhm04TrPzduB6ZOgA=";
```
