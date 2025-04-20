From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechat-unwrapped: 4.5.1 -> 4.6.2
Date: Sun, 20 Apr 2025 00:53:38 +0000
Message-ID: <400201.rc2051609318@nixpkgs.nixlore.dev>
In-Reply-To: <400201.patch.26d396ad8d5c@nixpkgs.nixlore.dev>
References: <400201@nixpkgs.nixlore.dev> <400201.patch.26d396ad8d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400201#discussion_r2051609318
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -167,13 +173,28 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doInstallCheck = true;
> +
>    installCheckPhase = ''
>      $out/bin/weechat --version
>    '';
>  
> +  passthru.updateScript = writeScript "update-fstar" ''

```suggestion
  passthru.updateScript = writeScript "update-weechat" ''
```
