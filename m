From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Thu, 04 Jul 2024 15:48:29 +0000
Message-ID: <315409.rc1665871006@nixpkgs.nixlore.dev>
In-Reply-To: <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1665871006
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    avahi
> +    avahi-compat
> +    bluez
> +    ffmpeg
> +    fftw
> +    flac
> +    fmt
> +    git

But I guess we don't need this `git` or should put it in `nativeBuildInputs`?

It's used like this: https://github.com/ossia/libossia/blob/34f7737330f195fdb67214ea7f9a6cc038deaa0c/cmake/OssiaDeps.cmake#L70
```cmake
  execute_process(COMMAND ${GIT_EXECUTABLE} submodule sync --recursive
                  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
                  COMMAND_ERROR_IS_FATAL ANY)
```
