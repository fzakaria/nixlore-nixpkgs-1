From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Tue, 12 Mar 2024 22:29:46 +0000
Message-ID: <288898.rc1522192872@nixpkgs.nixlore.dev>
In-Reply-To: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1522192872
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  postInstall =
> +    let
> +      appCheck = isApp: isApp && stdenv.isDarwin;
> +      appSuffix = isApp: if appCheck isApp then ".app" else "";
> +      outDir = isApp: if appCheck isApp then "$out/Applications" else "$out/bin";
> +      artifactPath = name: isApp: "extras/${name}/${name}_artefacts/Release/${name}${appSuffix isApp}";
> +      mvArtefact = name: isApp: "mv ${artifactPath name isApp} ${outDir isApp}";

Should this be `mvArtifact`? Artefact seems like a spelling error.
Edit: Turns out _artefact_ is the British English spelling and _artifact_ is the US English spelling. I see that it's spelled as _artifact_ later on in this line (`artifactPath`). I think we should pick one or the other to go with rather than mixing and matching.
