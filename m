From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Thu, 12 Jun 2025 08:43:11 +0000
Message-ID: <413330.rc2142078567@nixpkgs.nixlore.dev>
In-Reply-To: <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2142078567
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +    dbus
> +    krb5
> +    xcbutilcursor
> +    xcbutilkeysyms
> +    xcbutilwm
> +  ];
> +
> +  unpackPhase = ''

how is it supposed to work without unpackPhase ?
should I add something elsewhere ?
without the unpackPhase I get : 
```console
building '/nix/store/w60c38nmh64yg311293sfjwialfl74bn-fmodstudio-2.03.08.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/qps94jas728w9bza66jc1spfiahmijhw-fmodstudio-src-2.03.08
do not know how to unpack source archive /nix/store/qps94jas728w9bza66jc1spfiahmijhw-fmodstudio-src-2.03.08
error: builder for '/nix/store/w60c38nmh64yg311293sfjwialfl74bn-fmodstudio-2.03.08.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qps94jas728w9bza66jc1spfiahmijhw-fmodstudio-src-2.03.08
       > do not know how to unpack source archive /nix/store/qps94jas728w9bza66jc1spfiahmijhw-fmodstudio-src-2.03.08
       For full logs, run:
         nix log /nix/store/w60c38nmh64yg311293sfjwialfl74bn-fmodstudio-2.03.08.drv
```
