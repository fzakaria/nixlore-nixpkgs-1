From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:40:49 +0000
Message-ID: <318226.rc1689946614@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689573326@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689573326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689946614
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff
> @@ -0,0 +1,31 @@
> [...]
> +                                   const char* base)
> + {
> +@@ -165,6 +175,9 @@ void cmSearchPath::AddPrefixPaths(const std::vector<std::string>& paths,
> +     subdir = "lib";
> +   } else if (this->FC->CMakePathName == "FRAMEWORK") {
> +     subdir.clear(); // ? what to do for frameworks ?
> ++  } else if (IsBinPrefixDisabled()) {
> ++      // don't look at the bin component of CMAKE_PREFIX_PATH

Additionally, this doesn't explain why anyone would consider disabling this: "prevent find_program from looking into CMAKE_PREFIX_PATH to avoid picking up the wrong platform's executables"
