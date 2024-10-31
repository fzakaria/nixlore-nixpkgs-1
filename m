From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unclog: init at 0.7.3
Date: Thu, 31 Oct 2024 10:36:14 +0000
Message-ID: <349227.rc1824235342@nixpkgs.nixlore.dev>
In-Reply-To: <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
References: <349227@nixpkgs.nixlore.dev> <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349227#discussion_r1824235342
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unclog/package.nix b/pkgs/by-name/un/unclog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "unclog";
> +  # v0.7.3 is the latest release of Unclog, however Clippy throws an error when
> +  # compiling due to the `time` dependency. PR#233 (aa4ca81) resolves this.
> +  version = "aa4ca81bd33e6e05bd51075bcd6abbfd0e8eca56";

```suggestion
  version = "0.7.3-unstable-2024-07-29";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning

(also remove `rec`)
