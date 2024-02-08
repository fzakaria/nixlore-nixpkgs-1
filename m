From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: 1.0.20211006 -> 1.0.20230411
Date: Thu, 08 Feb 2024 10:24:20 +0000
Message-ID: <286906.rc1482736879@nixpkgs.nixlore.dev>
In-Reply-To: <286906.rc1481854457@nixpkgs.nixlore.dev>
References: <286906@nixpkgs.nixlore.dev> <286906.rc1481854457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286906#discussion_r1482736879
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch b/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch
> @@ -6,7 +6,7 @@ index 9f064eb..fe74df5 100644
>  -set(CLOUDFLARE_BRANCH gcc.amd64) # Cloudflare zlib branch
>  -
>   ExternalProject_Add(zlib
> --    GIT_REPOSITORY "${git_protocol}://github.com/ningfei/zlib.git"
> +-    GIT_REPOSITORY "https://github.com/ningfei/zlib.git"
>  -    GIT_TAG "${CLOUDFLARE_BRANCH}"
>  +    URL file://@cloudflareZlib@

Yep, I've kept your patch. I just had to modify to accommodate changes in the original files introduced here https://github.com/rordenlab/dcm2niix/commit/5c016bdf58f4d799a6b7e7214bd3423808cee824 and here https://github.com/rordenlab/dcm2niix/commit/cdc755cfc59e7a106618cf917e879353151f0e1a
