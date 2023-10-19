From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-file: init at 1.0.0
Date: Thu, 19 Oct 2023 12:03:03 +0000
Message-ID: <262046.rc1365399426@nixpkgs.nixlore.dev>
In-Reply-To: <262046.patch.86498a74a769@nixpkgs.nixlore.dev>
References: <262046@nixpkgs.nixlore.dev> <262046.patch.86498a74a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262046#discussion_r1365399426
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/file.nix b/pkgs/tools/security/pass/extensions/file.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "pass-file";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dvogt23";
> +    repo = "pass-file";
> +    rev = "f5faf708a25ec553792c5aee7af2b20f77eb471a";
> +    sha256 = "66adf1759582cc79cb40165920753f2166f760d46f9c85c6d482a6455d1beb27";

```suggestion
    repo = pname;
    rev = version;
    hash = "";
```

run nix-build -A pkg and replace `""` with the shown hash
