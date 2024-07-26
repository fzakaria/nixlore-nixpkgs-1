From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 09:32:37 +0000
Message-ID: <318226.rc1692777890@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1692086074@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1692086074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692777890
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff
> @@ -0,0 +1,36 @@
> [...]
> ++static bool IsBinPrefixDisabled(void)
> ++{
> ++  enum States { UNDEFINED, DISABLED, ENABLED };
> ++  static States state = UNDEFINED;
> ++  if (state == UNDEFINED) {
> ++    state = cmSystemTools::GetEnvVar("NIXPKGS_CMAKE_IGNORE_PREFIX_PATH_FOR_BIN_SEARCH") != std::nullopt ? DISABLED : ENABLED;
> ++  }
> ++  return state == DISABLED;

Aaah! I should wear glasses xD
