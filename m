From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sat, 23 Nov 2024 18:34:34 +0000
Message-ID: <333545.rc1855246436@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1855171619@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1855171619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855246436
X-GitHub-Login: beardhatcode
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

The problem is that the install scripts of the tfjs node_modules fetches random files from the internet (in this case the src[3]) and it needs to use node-gyp. I did not find any other package that manages to fix this properly. Only photoprism has something that might be interesting that we could look into (but I would like to deffer that to a future PR)
