From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Sat, 17 Aug 2024 01:03:18 +0000
Message-ID: <334984.c2294508768@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2294508768
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am no expert, however a while ago I made a derivation for wallpaper-engine that worked. It has ugly hacks that are probably not needed anymore, but anyway, it could be helpful for dependency list issue (that `full` in extraBuildInputs): ...

Thanks a lot for sharing these. I vaguely remember I did something like these for the old qt5 plugin a long time ago, but it failed on qt6. It turns out the CMake flag `"-DQt6_DIR=${qtbase}/lib/cmake/Qt6"` solves the problem for me. It seems simply putting `qtbase` in `buildInputs` is insufficient for CMake to find Qt6.

> But sadly, all attempts have failed. I am not sure how kde plasma finds dependencies of its plugins, there should be some way other than making deps globally visible.

Currently python is no longer required in the environment after the script is patched. But the rest is still needed.

@K900 @SuperSandro2000 May I ask if you have any suggestion on fixing this?
