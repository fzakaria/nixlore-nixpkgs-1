From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 08:36:55 +0000
Message-ID: <316431.rc1654383217@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1654383217
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  postInstall = ''
> +    install -Dm444 ${icon} $out/share/icons/hicolor/64x64/apps/tigerjython.png
> +  '';
> +
> +  # Tests need a DISPLAY
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Generally better to keep usage of `with` to a minimum
