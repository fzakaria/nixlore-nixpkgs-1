From: "adamjhf" <adamjhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tailwindcss_4: init at 4.0.6
Date: Sat, 15 Feb 2025 23:50:25 +0000
Message-ID: <382426.rc1957211168@nixpkgs.nixlore.dev>
In-Reply-To: <382426.rc1957209475@nixpkgs.nixlore.dev>
References: <382426@nixpkgs.nixlore.dev> <382426.rc1957209475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382426#discussion_r1957211168
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    wrapProgram $out/bin/tailwindcss --prefix LD_LIBRARY_PATH : ${
> +      lib.makeLibraryPath [ stdenv.cc.cc.lib ]
> +    }
> +  '';
> +
> +  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
> +    ${tailwindcss_4}/bin/tailwindcss --help > $out
> +  '';

Thanks!
