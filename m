From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Mon, 04 Mar 2024 21:57:46 +0000
Message-ID: <290729.rc1511849659@nixpkgs.nixlore.dev>
In-Reply-To: <290729.rc1500723070@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.rc1500723070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1511849659
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmonger.nix b/nixos/modules/services/security/certmonger.nix
> @@ -0,0 +1,89 @@
> [...]
> +        StateDirectory = "certmonger";
> +        RuntimeDirectory = "certmonger";
> +        StateDirectoryMode = "0750";
> +        RuntimeDirectoryMode = "0750";
> +        PIDFile = "/run/certmonger/certmonger.pid";
> +        ExecStart = "${cfg.package}/bin/certmonger -S -p /run/certmonger/certmonger.pid -n";
> +        BusName = "org.fedorahosted.certmonger";
> +      };

I don't think "sandboxing" is possible. 
certmonger for example has ability to execute commands eg.: `systemctl restart nginx` -> when some cert is recreated/extended.
Maybe we can do something like in: https://github.com/NixOS/nixpkgs/blob/989bc7bc160793db55ecb07f975bcc5abd9f735e/nixos/modules/programs/rust-motd.nix#L114C1-L133C26
But I'm not systemd sandbox master :(
