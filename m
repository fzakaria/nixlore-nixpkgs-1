From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sun, 17 Dec 2023 22:26:43 +0000
Message-ID: <274806.rc1429292071@nixpkgs.nixlore.dev>
In-Reply-To: <274806.rc1429289407@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev> <274806.rc1429289407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#discussion_r1429292071
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -4,20 +4,21 @@
> [...]
> +  version = "0.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "sorairolake";
>      repo = "qrtool";
>      rev = "v${version}";
> -    sha256 = "sha256-jrvNZGO1VIDo6Mz3NKda1C7qZUtF9T00CAFK8yoGWjc=";
> +    sha256 = "sha256-PXjggeDofrrS32XdqnOgAMlAiw+/7eMQpELw8EmiwNI=";

https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo

```
cargoHash should instead be used for [SRI](https://www.w3.org/TR/SRI/) hashes. For example:
```

same logic applies for `sha256`
