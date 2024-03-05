From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Tue, 05 Mar 2024 02:16:12 +0000
Message-ID: <292873.rc1512043617@nixpkgs.nixlore.dev>
In-Reply-To: <292873.rc1511954371@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.rc1511954371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1512043617
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,203 @@
> [...]
> +          use a DyanmicUser the service will need to have been started at least
> +          once before you can move the locally existing model into
> +          `/var/lib/tabby`. You can set the model to 'none' and tabby will
> +          startup and fail to download a model, but will have created the
> +          `/var/lib/tabby` directory. You can then copy over the model manually
> +          into `/var/lib/tabby`, update the model option to the name you just
> +          downloaded and copied over then `nixos-rebuild switch` to start using
> +          it.

Yeah, I had a hard time writing that out and it isn't a simple nor straighforward process to explain due to the implementations details of `DynamicUser` systemd config leaking. I'd be happy to revisit this and make it simpler to load models that the user already downloaded outside of the scope of the systemd service in a followup.
