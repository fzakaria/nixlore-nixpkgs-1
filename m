From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Tue, 12 May 2026 23:37:22 +0000
Message-ID: <405918.rc3230486526@nixpkgs.nixlore.dev>
In-Reply-To: <405918.rc3222977862@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev> <405918.rc3222977862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#discussion_r3230486526
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendsviewer-next/package.nix b/pkgs/by-name/le/legendsviewer-next/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +    # Version matches expected
> +    curl -f http://localhost:15421/api/version | grep ${version}
> +
> +    kill -KILL "$COPROC_PID"
> +
> +    runHook postInstallCheck
> +  '';

@SuperSandro2000

I switched to strictly using curl for checking if the server is up and retrying every second to fix the issue.

Hopefully 5 minutes is long enough for the test suite to reliably not fail? Should I have it longer/infinite? It usually takes ~1 second to boot up on my relatively weak/old system.
