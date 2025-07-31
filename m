From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Thu, 31 Jul 2025 12:19:09 +0000
Message-ID: <417221.rc2245224243@nixpkgs.nixlore.dev>
In-Reply-To: <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2245224243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -47,17 +47,17 @@ stdenv.mkDerivation rec {
>      "http_upload"
>    ];
>    src = fetchurl {
> -    url = "https://prosody.im/downloads/source/${pname}-${version}.tar.gz";
> -    sha256 = "R9cSJzwvKVWMQS9s2uwHMmC7wmt92iQ9tYAzAYPWWFY=";
> +    url = "https://prosody.im/downloads/source/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://prosody.im/downloads/source/prosody-${finalAttrs.version}.tar.gz";
```
otherwise any override to pname breask the download url
