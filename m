From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 19 Nov 2023 18:33:33 +0000
Message-ID: <263404.rc1398472674@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#discussion_r1398472674
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      --prefix LD_LIBRARY_PATH ':' "$libs" \
> +      --suffix-each GTK_PATH ':' "$gtk_modules"
> +  '';
> +
> +  passthru.tests.firefoxpwa = nixosTests.firefoxpwa;
> +
> +  meta = with lib; {
> +    description = "A tool to install, manage and use Progressive Web Apps (PWAs) in Mozilla Firefox";

```suggestion
    description = "A tool to install, manage and use Progressive Web Apps (PWAs) in Mozilla Firefox";
    longDescription = ''
        To install it on NixOS  you need to add 
        the following options:
         programs.firefox.nativeMessagingHosts.packages = [ pkgs.firefoxpwa ];
          environment.systemPackages = [ pkgs.firefoxpwa ];
          As it needs to be both in the PATH and in the nativeMessagingHosts
    '';
```
