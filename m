From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pesign: fix build with gcc14, modernize
Date: Tue, 01 Apr 2025 21:09:13 +0000
Message-ID: <395125.rc2023680990@nixpkgs.nixlore.dev>
In-Reply-To: <395125.patch.34dbfa428123@nixpkgs.nixlore.dev>
References: <395125@nixpkgs.nixlore.dev> <395125.patch.34dbfa428123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395125#discussion_r2023680990
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesign/package.nix b/pkgs/by-name/pe/pesign/package.nix
> @@ -11,17 +12,26 @@
> [...]
>    pname = "pesign";
>    version = "116";
>  
>    src = fetchFromGitHub {
>      owner = "rhboot";
>      repo = "pesign";
> -    rev = version;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
while we're at it
