From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: unstable-2024-01-02 -> 24.0.0
Date: Mon, 17 Jun 2024 18:16:27 +0000
Message-ID: <318203.c2174036464@nixpkgs.nixlore.dev>
In-Reply-To: <318203@nixpkgs.nixlore.dev>
References: <318203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318203#issuecomment-2174036464
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Basalt has just been "replaced" with a more generic dynamic library interface, so Basalt now has to be compiled separately and loaded through an environment variable:

https://gitlab.freedesktop.org/monado/monado/-/blob/main/src/xrt/auxiliary/tracking/t_tracker_slam.cpp#L48

https://gitlab.freedesktop.org/mateosss/basalt

> If you want to run OpenXR application with Monado, you need to set the
environment variable VIT_SYSTEM_LIBRARY_PATH to the path of the basalt library.
By default, Monado will try to load the library from /usr/lib/libbasalt.so if
the environment variable is not set.
