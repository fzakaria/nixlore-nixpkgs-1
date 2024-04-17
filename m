From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Wed, 17 Apr 2024 17:01:50 +0000
Message-ID: <300682.rc1569172726@nixpkgs.nixlore.dev>
In-Reply-To: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev> <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#discussion_r1569172726
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hid-fanatecff";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gotzl";
> +    repo = "hid-fanatecff";
> +    rev = "0.1";

```suggestion
    rev = "refs/tags/${lib.versions.majorMinor version}";
```

Maybe we can use `lib.versions.majorMinor` here to maintain the version number in one place only.
What do you think?
