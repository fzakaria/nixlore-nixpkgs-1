From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Thu, 25 Jul 2024 21:10:02 +0000
Message-ID: <318226.rc1692129931@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1692086074@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1692086074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692129931
X-GitHub-Login: paparodeo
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

not sure i understand. there need to be 3 states. undefined, disabled and enabled. with a boolean there are only two states so it is not possible to know if the call to getenv took place or not.

the reason i didn't just do `return getenv("NIXPKGS_...") != NULL` was to just avoid searching the env on every call and keep the change minimal impact. tho admittedly it probably doesn't really matter either way.
