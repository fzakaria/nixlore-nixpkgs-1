From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Thu, 22 May 2025 17:51:23 +0000
Message-ID: <409458.rc2103109562@nixpkgs.nixlore.dev>
In-Reply-To: <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2103109562
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    patches = [
> +      ./library.patch
> +    ];
> +
> +    postPatch = ''
> +      substituteInPlace wordfence/util/library.py \
> +        --replace '@PCRE_OUT@' "${pcre.out}" \
> +        --replace '@HS_OUT@'  "${hyperscan.out}"

```suggestion
      substituteInPlace wordfence/util/library.py \
        --replace-fail '@PCRE_OUT@' "${pcre.out}" \
        --replace-fail '@HS_OUT@'  "${hyperscan.out}"
```
