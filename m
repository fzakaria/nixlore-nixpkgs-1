From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localproxy: patch to fix boost
Date: Mon, 10 Mar 2025 10:33:10 +0000
Message-ID: <388649.rc1987019750@nixpkgs.nixlore.dev>
In-Reply-To: <388649.patch.87718a9f9583@nixpkgs.nixlore.dev>
References: <388649@nixpkgs.nixlore.dev> <388649.patch.87718a9f9583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388649#discussion_r1987019750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localproxy/package.nix b/pkgs/by-name/lo/localproxy/package.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy/commit/de8779630d14e4f4969c9b171d826acfa847822b.patch";
>        hash = "sha256-11k6mRvCx72+5G/5LZZx2qnx10yfKpcAZofn8t8BD3E=";
>      })
> +    (fetchpatch {
> +      name = "boost187.patch";
> +      url = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy/commit/7cb3478c26d09ed2056200bfbbd44e14e17e23d8.patch";

Since the PR was squash merged, that commit is dangling. 

```suggestion
      url = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy/commit/12022770e89c6787c3eda4ca01a7cedaf2affa92.patch";
```
id the ci change causes problem, please add the file(s) to excludes.
