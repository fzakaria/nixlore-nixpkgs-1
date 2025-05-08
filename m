From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Thu, 08 May 2025 19:15:46 +0000
Message-ID: <405320.c2864038955@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2864038955
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I cannot update to `5.14.1`, because the build is broken:
```
CMake Error in Telegram/CMakeLists.txt:
  Imported target "external_td" includes non-existent path

    "/build/Libraries/td"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

This [was fixed on dev](https://github.com/telegramdesktop/tdesktop/pull/29256) and in their [cmake submodule](https://github.com/desktop-app/cmake_helpers/pull/385), but isn't released yet. Not even https://desktop.telegram.org/ ships >=5.14 for Linux.
