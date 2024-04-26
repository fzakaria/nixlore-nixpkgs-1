From: "systemofapwne" <systemofapwne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: fix for python module failing to install
Date: Fri, 26 Apr 2024 10:44:34 +0000
Message-ID: <306273.rc1580852302@nixpkgs.nixlore.dev>
In-Reply-To: <306273.rc1580677585@nixpkgs.nixlore.dev>
References: <306273@nixpkgs.nixlore.dev> <306273.rc1580677585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306273#discussion_r1580852302
X-GitHub-Login: systemofapwne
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

Do you have a suggestion on how to utilize upstreams direct call to setuptools for this package here? I am rather fresh to nix and still learning about the details.
