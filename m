From: "Frostlefog" <Frostlefog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Mon, 27 Oct 2025 20:10:23 +0000
Message-ID: <380493.c3453109908@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-3453109908
X-GitHub-Login: Frostlefog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using sdl3 fixes the audio

(lib.cmakeFeature "GAMEWINDOW_SYSTEM" "SDL3")
(lib.cmakeBool "SDL3_VENDORED" false)

using this lines in the cmakeFlags and removing the sdl3 audio line makes it working
