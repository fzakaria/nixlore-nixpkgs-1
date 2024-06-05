From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Wed, 05 Jun 2024 15:07:34 +0000
Message-ID: <295107.rc1627965563@nixpkgs.nixlore.dev>
In-Reply-To: <295107@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1627965563
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/fixed-cmakes.patch b/pkgs/by-name/ba/basalt-monado/fixed-cmakes.patch
> @@ -0,0 +1,353 @@
> [...]
> ++#      if(_dir MATCHES ".*/eigen(/unsupported)?$")
> ++#        string(REGEX REPLACE "(^${CMAKE_SOURCE_DIR}.*$)" "$<BUILD_INTERFACE:\\1>" _dir "${_dir}")
> ++#      endif()
> ++#      list(APPEND _include_dirs_new "${_dir}")
> ++#    endforeach()
> ++#    set_target_properties(${_target} PROPERTIES INTERFACE_INCLUDE_DIRECTORIES "${_include_dirs_new}")
> ++#  endforeach()
> ++#endif()

Any reason these are commented out instead of removed?
