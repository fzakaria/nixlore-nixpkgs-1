From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xan: init at 0.42.0
Date: Sun, 26 Jan 2025 22:57:42 +0000
Message-ID: <375564.rc1929888870@nixpkgs.nixlore.dev>
In-Reply-To: <375564.patch.d3f0bc0c62df@nixpkgs.nixlore.dev>
References: <375564@nixpkgs.nixlore.dev> <375564.patch.d3f0bc0c62df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375564#discussion_r1929888870
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xan/package.nix b/pkgs/by-name/xa/xan/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  # FIXME: tests fail and I do not have the time to investigate. Temporarily disable
> +  # tests so that we can manually run and test the package for packaging purposes.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "The CSV magician";

`meta.description` must (see [docs](https://github.com/NixOS/nixpkgs/blob/479d8786151352de75ea8198ec40624ee18f1f00/pkgs/README.md#meta-attributes)):
- Not start with the definite article.
- Provide factual information.

I don't think it's really clear what a "CSV magician" is. Instead, something like this might be better:

```suggestion
    description = "Command line tool to process CSV files directly from the shell";
```
