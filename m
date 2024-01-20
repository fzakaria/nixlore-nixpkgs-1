From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sat, 20 Jan 2024 00:28:08 +0000
Message-ID: <276866.rc1460080084@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1459347609@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1459347609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1460080084
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +                        command = mkIf (config.kind == "ssh") (
> +                          (
> +                            s:
> +                            "ssh -i ${s.privateKey} ${s.user}@${s.server} ${
> +                              optionalString (s.path != null) "bupstash serve ${s.path}"
> +                            }"
> +                          )
> +                            config.ssh

Are you refering to the shh force command ? If yes it cannot overwrite it.
If you are talking about the `command` option of the repository, it should fail if the user sets `kind = "ssh"` and `command = "..."`
