From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Thu, 29 Feb 2024 14:04:39 +0000
Message-ID: <292024.rc1507638784@nixpkgs.nixlore.dev>
In-Reply-To: <292024.patch.184edcc5d4e8@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev> <292024.patch.184edcc5d4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#discussion_r1507638784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxml/package.nix b/pkgs/by-name/gx/gxml/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  propagatedBuildInputs = [
> +    libxml2
> +    glib
> +    libgee
> +  ];
> +
> +  preBuildPhase = ''
> +    substituteInPlace gxml/gxml.pc.in --replace "@prefix@/include" "@includedir@"

Conventionally, we use `postPatch` hook for changes like this. Also `--replace` is deprecated now:

```suggestion
  postPatch = ''
    substituteInPlace gxml/gxml.pc.in --replace-fail "@prefix@/include" "@includedir@"
```
