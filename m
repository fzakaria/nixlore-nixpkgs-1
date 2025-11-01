From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack-link: init at 0.2.4
Date: Sat, 01 Nov 2025 15:15:52 +0000
Message-ID: <423607.rc2483762366@nixpkgs.nixlore.dev>
In-Reply-To: <423607.patch.9efc113722a4@nixpkgs.nixlore.dev>
References: <423607@nixpkgs.nixlore.dev> <423607.patch.9efc113722a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423607#discussion_r2483762366
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jack-link/package.nix b/pkgs/by-name/ja/jack-link/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "jack-link";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "rncbc";
> +    repo = "jack_link";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-bIB3lxKKaI8DLtmnkRTTHXDopCZ3FAv15cAYcyJcBYA=";

Using `tag` is better, because you can't accidentally checkout a branch with the same name (assuming upstream uses tags!).

`sha256 =` is deprecated, `hash` is the way to go.

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-bIB3lxKKaI8DLtmnkRTTHXDopCZ3FAv15cAYcyJcBYA=";
```
