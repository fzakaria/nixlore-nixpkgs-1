From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:18:48 +0000
Message-ID: <328519.rc1684985712@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189282411@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189282411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1684985712
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pname = "go-encore";
> +  version = "1.22";
> +
> +  src = fetchFromGitHub {
> +    owner = "encoredev";
> +    repo = "go";
> +    rev = "encore-go${version}";
> +    sha256 = "sha256-SSa3CoUS6JMfs6T1PMb3NK8UeJnpLlTIn46/3oCTnL8=";

Use of `hash` is preferred over `sha256` as it allows future flexibility should the hash algorithm be changed, e.g. to use `sha512` instead of `sha256`:
```suggestion
    hash = "sha256-SSa3CoUS6JMfs6T1PMb3NK8UeJnpLlTIn46/3oCTnL8=";
```
