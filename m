From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Mon, 26 May 2025 15:56:28 +0000
Message-ID: <361155.rc2107599286@nixpkgs.nixlore.dev>
In-Reply-To: <361155.rc2106624146@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.rc2106624146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r2107599286
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unrar2-cffi/default.nix b/pkgs/development/python-modules/unrar2-cffi/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    pytest
> +
> +    runHook postCheck
> +  '';

In some cases you need need to add something like `preCheck = "rm -r unrar";` (otherwise the source folder conflicts with installed module). I can check whether that would work in an hour or so.
