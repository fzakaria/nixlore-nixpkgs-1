From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-sync-client: init at 1.7.0
Date: Tue, 21 May 2024 23:24:05 +0000
Message-ID: <312588.rc1609051095@nixpkgs.nixlore.dev>
In-Reply-To: <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
References: <312588@nixpkgs.nixlore.dev> <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312588#discussion_r1609051095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-sync-client/package.nix b/pkgs/by-name/fi/firefox-sync-client/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with lib; {
> +    description = "Commandline-utility to list/view/edit/delete entries in a firefox-sync account.";
> +    homepage = "https://github.com/Mikescher/firefox-sync-client";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.skamdart ];
> +    mainProgram = "ffsclient";
> +  };
> +  passthru.updateScript = nix-update-script { };

Please between vendorHash and meta, ideally with and empty line before and after. Putting it down here will effectively hide it, as meta is usually the last thing in a package.
