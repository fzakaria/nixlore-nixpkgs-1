From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: fix for python module failing to install
Date: Fri, 26 Apr 2024 08:32:53 +0000
Message-ID: <306273.rc1580677585@nixpkgs.nixlore.dev>
In-Reply-To: <306273.patch.12f5fb3c3e06@nixpkgs.nixlore.dev>
References: <306273@nixpkgs.nixlore.dev> <306273.patch.12f5fb3c3e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306273#discussion_r1580677585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/uhd/python-api.patch b/pkgs/applications/radio/uhd/python-api.patch
> @@ -0,0 +1,20 @@
> [...]
> +index fdf612747..a67631bc0 100644
> +--- a/host/python/CMakeLists.txt
> ++++ b/host/python/CMakeLists.txt
> +@@ -174,6 +174,7 @@ add_custom_command(OUTPUT ${TIMESTAMP_FILE}
> +   DEPENDS ${PYUHD_FILES})
> + 
> + add_custom_target(pyuhd_library ALL DEPENDS ${TIMESTAMP_FILE} pyuhd)
> ++set(HAVE_PYTHON_VIRTUALENV FALSE)

Perhaps instead of this, and the `string(REGEX REPLACE`, we can modify the command upstream uses here:

https://github.com/EttusResearch/uhd/blob/50fa3baa2e11ea3b30d5a7e397558e9ae76d8b00/host/python/CMakeLists.txt#L179-L180

? What do you think? Perhaps upstream will also accept such a change..
