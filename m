From: "Dawoox" <Dawoox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities-cli: init at 0.0.18
Date: Fri, 23 Feb 2024 08:59:42 +0000
Message-ID: <290514.rc1500373974@nixpkgs.nixlore.dev>
In-Reply-To: <290514.rc1500356347@nixpkgs.nixlore.dev>
References: <290514@nixpkgs.nixlore.dev> <290514.rc1500356347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290514#discussion_r1500373974
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-cli/package.nix b/pkgs/by-name/ne/neocities-cli/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  exes = [ "neocities" ];
> +
> +  passthru.updateScript = bundlerUpdateScript "neocities";
> +
> +  meta = with lib; {
> +    description = "The Neocities Gem - A CLI and library for using the Neocities web site API.";
> +    homepage = "https://github.com/neocities/neocities-ruby";
> +    license = licenses.unfree;

After digging a bit further in the source code of the project I found that in the Gemspec `spec.license = "MIT"`.
Should we consider that as enough to mark it with the MIT license, or do you still want me to contact upstream to get a definitive answer ?
