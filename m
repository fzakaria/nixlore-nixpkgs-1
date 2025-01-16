From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: remove duplicate
Date: Thu, 16 Jan 2025 17:05:26 +0000
Message-ID: <374336.rc1918907623@nixpkgs.nixlore.dev>
In-Reply-To: <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev> <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336#discussion_r1918907623
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -643,6 +643,7 @@ mapAliases {
>    kramdown-rfc2629 = throw "'kramdown-rfc2629' has been renamed to/replaced by 'rubyPackages.kramdown-rfc2629'"; # Converted to throw 2024-10-17
>    krb5Full = krb5;
>    krita-beta = throw "'krita-beta' has been renamed to/replaced by 'krita'"; # Converted to throw 2024-10-17
> +  ktop = kubectl-ktop throw "'ktop' has been removed as duplicate to 'kubectl-ktop'";

Is the combination of throw and having an alias actually possible or wouldn't it be more a `lib.warnOnInstantiate`?

Also we possibly might want to add a `# Added <date>` so that it's easier visible when that was added and then to convert to an actual throw )but I would see that as optional)
