From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt-explorer: init at 0.4.0-beta.6
Date: Fri, 28 Jun 2024 21:41:52 +0000
Message-ID: <323143.rc1659357652@nixpkgs.nixlore.dev>
In-Reply-To: <323143@nixpkgs.nixlore.dev>
References: <323143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323143#discussion_r1659357652
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/MQTT-Explorer/package.nix b/pkgs/by-name/mq/MQTT-Explorer/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    export CSC_IDENTITY_AUTO_DISCOVERY=false
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    # Yarn writes cache directories etc to $HOME.
> +    export HOME=$(mktemp -d)

```suggestion
    export HOME=$TMPDIR
```
