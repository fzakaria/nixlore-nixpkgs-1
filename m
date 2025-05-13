From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 10:36:27 +0000
Message-ID: <406725.rc2086496131@nixpkgs.nixlore.dev>
In-Reply-To: <406725.r2836181762@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.r2836181762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086496131
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    ln -s ${thisPkg}/usr/share $out/
> +    ln -s ${thisPkg}/var       $out/
> +    cp -r ${thisPkg}/usr/lib   $out/
> +
> +    servicePath=$out/lib/systemd/system/nordvpnd.service
> +
> +    # can have at most one ExecStart, use Exec instead which can be overriden
> +    substituteInPlace $servicePath --replace-fail ExecStart Exec

Why this in a package?
