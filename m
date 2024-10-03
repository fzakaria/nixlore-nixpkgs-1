From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Thu, 03 Oct 2024 08:50:45 +0000
Message-ID: <345558.rc1785863731@nixpkgs.nixlore.dev>
In-Reply-To: <345558.rc1785396005@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.rc1785396005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1785863731
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "stdoutisatty";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lilydjwg";
> +    repo = finalAttrs.pname;

Thank you for linking this interesting discussion! I didn't know. I have removed most superfluous use of `finalAttrs`. In particular, all fields of `src` are now spelled out explicitly. However, it does make me a bit uncomfortable to either:
- specify twice the version `"1.0"` which should clearly be identified, or
- use `rec` :laughing: 

So I opted for a slightly ugly fix: instead of defining `src.rev` with `version`, define `version` with `src.rev`:
```nix
  version = finalAttrs.src.rev;

  src = fetchFromGitHub {
    owner = "lilydjwg";
    repo = "stdoutisatty";
    rev = "1.0";
    hash = "sha256-NyVn9cxx0rY1ridNDTqe0pzcVhdLVaPCKT4hoQkQzRs=";
  };
```
Is it okay to do this? :laughing:
