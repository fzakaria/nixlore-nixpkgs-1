From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Tue, 12 Mar 2024 22:48:30 +0000
Message-ID: <288898.rc1522208280@nixpkgs.nixlore.dev>
In-Reply-To: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1522208280
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      outDir = isApp: if appCheck isApp then "$out/Applications" else "$out/bin";
> +      artifactPath = name: isApp: "extras/${name}/${name}_artefacts/Release/${name}${appSuffix isApp}";
> +      mvArtefact = name: isApp: "mv ${artifactPath name isApp} ${outDir isApp}";
> +    in
> +    ''
> +      ${lib.optionalString stdenv.isDarwin "mkdir $out/Applications"}
> +
> +      ${mvArtefact "Projucer" true}

I feel like there should be a desktop item for this, not sure if it typically exists on other distros. Thoughts?

(check out `makeDesktopItem` and `copyDesktopItems` if you want to try doing this)
