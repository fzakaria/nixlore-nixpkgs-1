From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 16:57:39 +0000
Message-ID: <276866.rc1459347609@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459347609
X-GitHub-Login: mweinelt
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

Will this silently override the command setting of the user?
