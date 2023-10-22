From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 17:44:16 +0000
Message-ID: <262731.rc1367943866@nixpkgs.nixlore.dev>
In-Reply-To: <262731.rc1367896222@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.rc1367896222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367943866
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

That's fair, though I'm not sure systemd actually *has* a validation command for tmpfiles. But if it does and we have to use `runCommand` to validate with it, we should still *definitely* use `passAsFile` rather than shell-escaping arguments to `echo .... >> ....`.
