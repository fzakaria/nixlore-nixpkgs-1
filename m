From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rs-git-fsmonitor: 0.1.3 (deleted) -> 0.2.0
Date: Mon, 03 Feb 2025 17:37:28 +0000
Message-ID: <379131.rc1939779833@nixpkgs.nixlore.dev>
In-Reply-To: <379131.patch.733b91ed5b96@nixpkgs.nixlore.dev>
References: <379131@nixpkgs.nixlore.dev> <379131.patch.733b91ed5b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379131#discussion_r1939779833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rs-git-fsmonitor/package.nix b/pkgs/by-name/rs/rs-git-fsmonitor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-WkqJSbtaJxaagJMsdFiVozi1SkrfxXyM9bdZeimwJag=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  fixupPhase = ''
> +    wrapProgram $out/bin/rs-git-fsmonitor --prefix PATH ":" "${lib.makeBinPath [ watchman ]}" ;
> +  '';

```suggestion
  postFixup = ''
    wrapProgram $out/bin/rs-git-fsmonitor --prefix PATH ":" "${lib.makeBinPath [ watchman ]}"
  '';
```
