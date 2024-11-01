From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Fri, 01 Nov 2024 15:08:00 +0000
Message-ID: <303209.rc1825932357@nixpkgs.nixlore.dev>
In-Reply-To: <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r1825932357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/tests.nix b/pkgs/by-name/te/terminusdb/tests.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # Initialise the server
> +    terminusdb store init --force
> +    # Start the server in the background and save its PID
> +    terminusdb serve &
> +    TERMINUSDB_PID=$!
> +    echo "TerminusDB PID: $TERMINUSDB_PID"
> +    # Give the server enough time to start
> +    sleep 5

This is prone to race conditions and might now work on systems with high load. Can we poll this instead and check maybe if the port is open?
