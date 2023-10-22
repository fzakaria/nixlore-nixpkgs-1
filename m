From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 13:08:11 +0000
Message-ID: <262731.rc1367903120@nixpkgs.nixlore.dev>
In-Reply-To: <262731.rc1367896222@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.rc1367896222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367903120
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

@Lassulus I don't think we really need to concern ourselves with such an assertion. Trying to replicate systemd validation logic in nixpkgs is a nightmare; as evidenced by the *massive* gobs of code we have for such purposes with networkd (which frequently ends up out of date and rejecting valid configs). If we want to validate this at all, we should do it in a derivation that uses the `tmpfiles` tool itself to validate *all* the files we put in `/etc/tmpfiles.d`
