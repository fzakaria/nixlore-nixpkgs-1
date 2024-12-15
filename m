From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nosqlbooster4mongo: init at 10.0.3
Date: Sun, 15 Dec 2024 16:34:06 +0000
Message-ID: <293885.rc1885758942@nixpkgs.nixlore.dev>
In-Reply-To: <293885.patch.b12e846f30c6@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev> <293885.patch.b12e846f30c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885#discussion_r1885758942
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
> +  '';
> +
> +  meta = {
> +    description = "Shell-centric GUI tool for MongoDB";
> +    homepage = "https://nosqlbooster.com/home";
> +    changelog = "https://nosqlbooster.com/blog/announcing-nosqlbooster-81/";

Let's make this dynamic, otherwise it will be out of date on the next update immediately.
