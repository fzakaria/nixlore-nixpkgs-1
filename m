From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 12:24:21 +0000
Message-ID: <262731.rc1367896222@nixpkgs.nixlore.dev>
In-Reply-To: <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367896222
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -20,6 +20,59 @@ in
> [...]
> +          "/var/lib/my-service/statefolder".d = {
> +            mode = "0755";
> +            user = "root";
> +            group = "root";
> +          };
> +        };
> +      };
> +      type = types.attrsOf (types.attrsOf (types.attrsOf (types.submodule ({ config, ... }: {

I think this is one `attrsOf` too deep. I'd rather write `type = "d";` than use an `attrsOf` for that last level, particularly because it currently indicates you should be able to do this:

```
systemd.tmpfiles.settings.foo."/bar" = {
  d.mode = "0755";
  f.argument = "baz";
};
```

Of course this is nonsense, since one path can only have one entry, but here I've made that path both a directory and a file.
