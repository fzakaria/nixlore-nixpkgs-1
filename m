From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sat, 23 Nov 2024 10:55:56 +0000
Message-ID: <333545.rc1855171619@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855171619
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,103 @@
> [...]
> +  unpackPhase = ''
> +    # Merge the app and the models from github
> +    tar -xzpf "${builtins.elemAt srcs 0}" recognize;
> +    tar -xzpf "${builtins.elemAt srcs 1}" recognize-${version}/models;
> +    mv recognize-${version}/models recognize
> +
> +    # Place the tensorflow lib at the right place for building
> +    cd recognize/node_modules/@tensorflow/tfjs-node/deps

Apologies if I forgot about something we discussed before, but I'm curious, did you try to package the node_modules stuff here via Nix fetchers or is that not feasible?

(non-blocking, would like to understand the reasoning for now)
