From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 13:52:31 +0000
Message-ID: <400799.rc2054171583@nixpkgs.nixlore.dev>
In-Reply-To: <400799.patch.1774663088df@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.patch.1774663088df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2054171583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -4,16 +4,44 @@
> [...]
> +        + ''
> +
> +          substituteInPlace pyproject.toml \
> +            --replace-fail "${pattern}" "numpy"
> +        '';
> +    });
> +  python = python3.override {
> +    packageOverrides = self: super: {

```suggestion
    self = python;
    packageOverrides = self: super: {
```
