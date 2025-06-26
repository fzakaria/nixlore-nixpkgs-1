From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Thu, 26 Jun 2025 17:55:15 +0000
Message-ID: <420296.rc2169603026@nixpkgs.nixlore.dev>
In-Reply-To: <420296.patch.c675af8ef1be@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev> <420296.patch.c675af8ef1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#discussion_r2169603026
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/make-installable.patch b/pkgs/by-name/vo/voicevox-engine/make-installable.patch
> @@ -1,26 +1,26 @@
> [...]
> -+  { path = "engine_manifest.json", format = ["sdist", "wheel"] },
> -+  { path = "presets.yaml", format = ["sdist", "wheel"] }
> ++[project.scripts]
> ++voicevox-engine = "run:main"
> ++
> ++[build-system]
> ++requires = ["hatchling"]
> ++build-backend = "hatchling.build"

The project no longer uses poetry, so I just went with an arbitrary alternate build backend.
