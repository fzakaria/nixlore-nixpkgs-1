From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ftx-prog: init at 0.4
Date: Thu, 31 Oct 2024 09:57:07 +0000
Message-ID: <315229.rc1824181345@nixpkgs.nixlore.dev>
In-Reply-To: <315229.patch.90069952aca7@nixpkgs.nixlore.dev>
References: <315229@nixpkgs.nixlore.dev> <315229.patch.90069952aca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315229#discussion_r1824181345
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftx-prog/package.nix b/pkgs/by-name/ft/ftx-prog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Linux command-line alternative to the FTDI FTProg utility for FTDI's FT-X series ";
> +    mainProgram = "ftx-prog";
> +    homepage = "https://github.com/richardeoin/ftx-prog";
> +    license = licenses.gpl2Plus;
> +    platforms = with platforms; linux ++ darwin;
> +    maintainers = [ maintainers.funkeleinhorn ];

```suggestion
  meta = {
    description = "Command-line alternative to the FTDI FTProg utility for FTDI's FT-X series";
    mainProgram = "ftx_prog";
    homepage = "https://github.com/richardeoin/ftx-prog";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = [ lib.maintainers.funkeleinhorn ];
```
