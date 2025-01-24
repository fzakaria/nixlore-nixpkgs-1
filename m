From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-cloud-documentai: init at 3.1.0
Date: Fri, 24 Jan 2025 20:17:34 +0000
Message-ID: <376392.rc1929189391@nixpkgs.nixlore.dev>
In-Reply-To: <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
References: <376392@nixpkgs.nixlore.dev> <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376392#discussion_r1929189391
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-documentai/default.nix b/pkgs/development/python-modules/google-cloud-documentai/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    pname = "google_cloud_documentai";
> +    inherit version;
> +    # https://pypi.org/project/google-cloud-documentai/3.1.0/#google_cloud_documentai-3.1.0.tar.gz
> +    hash = "sha256-7b156175efe99cc4faafc81beefe4a7867fd54b827ba5ca40c7e8f7d9cd4b525";

Thanks for the review @aucub, I tried to fix most of them.

Still unsure about this one though, here's what I tried:
```nushell
nixpkgs on  google-cloud-documentai [!+⇣] ➜ nix-prefetch-url --unpack https://files.pythonhosted.org/packages/f5/88/cad7f02dfb00eea0b9e58c94a7778db466511dea06d7f4ca6ce3ef68da1c/google_cloud_documentai-3.1.0.tar.gz --type sha256
path is '/nix/store/01zh3r1h7ng355f44q8qy9db2qw021sa-google_cloud_documentai-3.1.0.tar.gz'
0q4zallgs8l0yc0ipw5zfha1czw682yxw1azlkirdnj3afw59f3r

nixpkgs on  google-cloud-documentai ➜ nix-build -A python312Packages.google-cloud-documentai

error:
       … while evaluating the attribute 'drvPath'
         at /home/dori/Projects/3rdPart/nix/nixpkgs/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /home/dori/Projects/3rdPart/nix/nixpkgs/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: invalid SRI hash '0q4zallgs8l0yc0ipw5zfha1czw682yxw1azlkirdnj3afw59f3r'
```
Not sure if I got the wrong hash or the wrong way to build the package.
