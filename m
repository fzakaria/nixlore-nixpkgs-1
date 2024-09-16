From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Mon, 16 Sep 2024 17:42:02 +0000
Message-ID: <341414.c2353531166@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2353531166
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like having both `mimeTypes` and `addMimeTypes`, i think the `types.nullOr types.path` idea makes more sense. But a problem i see we now run into is that

```
types {
    foo/bar baz;
    foo/qux lux;
}
```

and

```
types {
    foo/bar baz;
}
types {
    foo/qux lux;
}
```

are not equivalent, since the second `types` block overwrites the first one rather than merge with it. Please correct me if I am wrong about this.

That means the initial version of the PR was more correct, but still a major UX footgun.
So the choice is either to go with the prior approach and add a loud warning, or engineer some mimetype merging tool.

> Convert the ${pkgs.mailcap}/etc/nginx/mime.types file to this form?

That would mean essentially vendoring the mailcap mimetypes list to avoid IFD, which puts its maintanance burden on us. (This could be aided with a test to check for equivalence with the one in mailcap.)

What about perhaps a scripted approach? Meaning a script that extracts the content of `${pkgs.mailcap}/etc/nginx/mime.types` and joins it with the proposed `services.nginx.mimeTypes`? As a start I made `sed -zE 's/^types\s*\{(.*)\}\s*$/\1/'`, but one problem with it is that it does not error if it finds no match...
