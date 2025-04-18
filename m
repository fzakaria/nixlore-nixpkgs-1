From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatbox: 1.11.3 -> 1.11.12
Date: Fri, 18 Apr 2025 05:03:49 +0000
Message-ID: <399638.rc2050037146@nixpkgs.nixlore.dev>
In-Reply-To: <399638.patch.0ab032520115@nixpkgs.nixlore.dev>
References: <399638@nixpkgs.nixlore.dev> <399638.patch.0ab032520115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399638#discussion_r2050037146
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
> @@ -2,35 +2,40 @@
> [...]
> -  passthru.updateScript = ''
> -    #!/usr/bin/env nix-shell
> -    #!nix-shell -i bash -p curl gnugrep common-updater-scripts
> -    version=$(curl -I -X GET https://chatboxai.app/install_chatbox/linux | grep -oP 'Chatbox-\K[0-9]+\.[0-9]+\.[0-9]+')
> -    update-source-version chatbox $version
> -  '';
> +  passthru = {
> +    src = source;

I could not find an example of this entry. Does this fix the problem of r-ryantm silently fails the update? [the log](https://r.ryantm.com/log/chatbox/2025-04-17.log)
