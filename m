From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Sun, 16 Nov 2025 22:01:57 +0000
Message-ID: <392984.rc2532270649@nixpkgs.nixlore.dev>
In-Reply-To: <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2532270649
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    hash = "sha256-sd+yQLEqMnNNEYofPCd8wXJeNh0TYBS/E9FzrzfGEsk=";
> +  };
> +
> +  mesonBuildType = "release";
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/de.capypara.FieldMonitor --prefix PATH ':' "$out/libexec"
> +  '';

Not a blocker, only to make sure that you know: there's a convention (documented somewhere, either in the Nixpkgs manual, or in contributing.md) that we order attributes by the phases they relate to: unpackPhase (src(s), cargoDeps), patch, configure (*Inputs), build, install (so, postInstall), fixup.
