From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojo: init at 0.3.2
Date: Fri, 31 Jan 2025 05:43:34 +0000
Message-ID: <378200.rc1936710770@nixpkgs.nixlore.dev>
In-Reply-To: <378200.patch.05cb5303586d@nixpkgs.nixlore.dev>
References: <378200@nixpkgs.nixlore.dev> <378200.patch.05cb5303586d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378200#discussion_r1936710770
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gojo/package.nix b/pkgs/by-name/go/gojo/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gojo";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "itchyny";
> +    repo = pname;

```suggestion
    repo = "gojo";
```

It is a bad practice in general to use pname everywhere. If someone overrides the pname, this will break the whole derivation.
