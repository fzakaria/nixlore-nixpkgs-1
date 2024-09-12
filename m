From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 12 Sep 2024 22:27:25 +0000
Message-ID: <341414.c2347350000@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2347350000
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what i envison:

In addition to defaults:

```
{ services.nginx = {
    mimeTypes."model/stl" = [ ".stl" ];
}; }
```

Replacing defaults:

```
{ services.nginx = {
    defaultMimeTypes = null;
    mimeTypes."model/stl" = [ ".stl" ];
}; }
```

with a warning in `mimeTypes.description` that conflicts with `defaultMimeTypes` are to be expected.

This is only my preference however, and maybe code-owner @RaitoBezarius have a different opinion
