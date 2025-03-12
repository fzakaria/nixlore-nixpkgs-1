From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:53:52 +0000
Message-ID: <368929.rc1991808018@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r1991808018
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/albyhub --prefix LD_LIBRARY_PATH : ${
> +      lib.makeLibraryPath [
> +        glalbyGo
> +        breezSdkGo
> +        ldkNode
> +        ldkNodeGo
> +        stdenv.cc.cc.lib

```suggestion
        (lib.getLib stdenv.cc.cc)
```
#354197

Same for other instances
