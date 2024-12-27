From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Fri, 27 Dec 2024 21:03:15 +0000
Message-ID: <368427.rc1898712914@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1898712914
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
> +
> +  executables = [ "Grayjay" ];
> +
> +  preBuild = ''
> +    rm -r Grayjay.ClientServer/wwwroot/web
> +    cp -r ${frontend} Grayjay.ClientServer/wwwroot/web'';

```suggestion
  preBuild = ''
    rm -r Grayjay.ClientServer/wwwroot/web
    cp -r ${frontend} Grayjay.ClientServer/wwwroot/web
  ''; 
```
