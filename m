From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Wed, 24 Jul 2024 08:09:01 +0000
Message-ID: <303758.rc1689335834@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1689335834
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    substituteInPlace $out/lib/systemd/system/gvmd.service \
> +      --replace-fail "/run/ospd/ospd-openvas.sock" "${ospd-openvas}/run/ospd/ospd-openvas.sock"
> +  '';
> +
> +  meta = {
> +    description = "The central management service between security scanners and the user clients";
> +    homepage = "https://github.com/greenbone/gvmd";
> +    changelog = "https://github.com/greenbone/gvmd/releases/tag/v$%7Bversion%7D";

```suggestion
    changelog = "https://github.com/greenbone/gvmd/releases/tag/v${version}";
```
