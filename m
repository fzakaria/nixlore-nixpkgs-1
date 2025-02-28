From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hot-resize: init at 0.1.1
Date: Fri, 28 Feb 2025 19:07:27 +0000
Message-ID: <385815.rc1975895194@nixpkgs.nixlore.dev>
In-Reply-To: <385815.patch.861f591eb72d@nixpkgs.nixlore.dev>
References: <385815@nixpkgs.nixlore.dev> <385815.patch.861f591eb72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385815#discussion_r1975895194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hot-resize/package.nix b/pkgs/by-name/ho/hot-resize/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "hot-resize";
> +  version = "v0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "liberodark";
> +    repo = "hot-resize";
> +    tag = "${finalAttrs.version}";

```suggestion
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "liberodark";
    repo = "hot-resize";
    tag = "v${finalAttrs.version}";
```
