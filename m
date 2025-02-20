From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:22:01 +0000
Message-ID: <329213.rc1963927944@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963927944
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
> @@ -0,0 +1,26 @@
> [...]
> +```nix
> +fooExt = openfoam.mkExtension {
> +  name = "foo";
> +  src = ./test-ext;
> +};
> +```
> +
> +If your extension is an executable, it can be added to `$PATH` as any other executable.

That's probably more convenient (and predictable, since e.g. Python is a well known example) with a `passthru.withExtensions` helper. Composing extensions in the system environment sounds brittle.
