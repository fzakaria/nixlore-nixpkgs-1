From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbtemulator: init at 1.22.0
Date: Sat, 23 Mar 2024 17:24:59 +0000
Message-ID: <298044.rc1536665421@nixpkgs.nixlore.dev>
In-Reply-To: <298044.rc1536628890@nixpkgs.nixlore.dev>
References: <298044@nixpkgs.nixlore.dev> <298044.rc1536628890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298044#discussion_r1536665421
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbtemulator/package.nix b/pkgs/by-name/cb/cbtemulator/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  passthru = {
> +    # Sets up a table and family, then inserts, and ensures it gets back the value.
> +    tests.smoketest = runCommand "cbtemulator-smoketest"
> +      {
> +        nativeBuildInputs = [ google-cloud-bigtable-tool ];
> +      } ''
> +      # Start the emulator
> +      ${lib.getExe pkgs.cbtemulator} &

Done
