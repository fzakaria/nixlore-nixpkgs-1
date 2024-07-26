From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 09:32:11 +0000
Message-ID: <318226.rc1692777338@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1692086074@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1692086074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692777338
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

static variables are allocated in the bss /data section of memory, not the stack, like global variables but it is scoped locally to the function. so `state` since it needs to be initialized to zero is probably in the bss segment.

if you printed out the address, &state, it would be the same on every call to the function.
