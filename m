From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libedgetpu: init at 0-unstable-2024-03-14
Date: Tue, 24 Sep 2024 09:19:50 +0000
Message-ID: <343786.rc1772977188@nixpkgs.nixlore.dev>
In-Reply-To: <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
References: <343786@nixpkgs.nixlore.dev> <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343786#discussion_r1772977188
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  NIX_CXXSTDLIB_COMPILE = "-std=c++17";
> +
> +  TFROOT = "${fetchFromGitHub {
> +    owner = "tensorflow";
> +    repo = "tensorflow";
> +    rev = "v2.16.1";
> +    sha256 = "sha256-UPvK5Kc/FNVJq3FchN5IIBBObvcHtAPVv0ARzWzA35M=";
> +  }}";

```suggestion
  TFROOT = fetchFromGitHub {
    owner = "tensorflow";
    repo = "tensorflow";
    rev = "v2.16.1";
    sha256 = "sha256-UPvK5Kc/FNVJq3FchN5IIBBObvcHtAPVv0ARzWzA35M=";
  };
```
