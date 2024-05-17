From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Fri, 17 May 2024 14:41:28 +0000
Message-ID: <310701.rc1605123935@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1605123935
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  fetchFromGitHub,
> +  python3Packages,
> +  lib,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "zotify";

```suggestion
{
  fetchFromGitHub,
  python3,
  lib,
}:

python3.pkgs.buildPythonApplication rec {
  pname = "zotify";
```

Will make the diff in the future significantly smaller if an override is needed.
