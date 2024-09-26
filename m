From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 26 Sep 2024 16:31:32 +0000
Message-ID: <341414.c2377432602@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2377432602
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> types {
>     foo/bar baz;
> }
> types {
>     foo/qux lux;
> }

In this variant, both types are added.



> What about perhaps a scripted approach? Meaning a script that extracts the content of ${pkgs.mailcap}/etc/nginx/mime.types and joins it with the proposed services.nginx.mimeTypes? As a start I made sed -zE 's/^types\s*\{(.*)\}\s*$/\1/', but one problem with it is that it does not error if it finds no match...

I tried to do something similar here:
https://github.com/NixOS/nixpkgs/pull/203433
