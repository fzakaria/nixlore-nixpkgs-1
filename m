From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 10:32:37 +0000
Message-ID: <265368.rc1407549695@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1407549695
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
> @@ -0,0 +1,445 @@
> [...]
> +
> +    users.groups.maubot = { };
> +
> +    systemd.services.maubot = rec {
> +      description = "maubot - a plugin-based Matrix bot system written in Python";
> +      after = [ "network.target" ] ++ wants ++ lib.optional hasLocalPostgresDB "postgresql.service";
> +      # all plugins get automatically disabled if maubot starts before synapse
> +      wants = lib.optional config.services.matrix-synapse.enable "matrix-synapse.service";

```suggestion
      wants = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
```
This change makes sure that if synapse is running with workers enabled, maubot will depend on matrix-synapse.target instead of matrix-synapse.service.
