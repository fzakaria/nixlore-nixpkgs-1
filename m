From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Fri, 28 Feb 2025 15:46:40 +0000
Message-ID: <374246.c2690983774@nixpkgs.nixlore.dev>
In-Reply-To: <374246@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#issuecomment-2690983774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to bisect here anything. That will just take a long time.

If we take a look at the logs we see this:

```
-- ADE: Downloading v0.1.2e.zip from https://github.com/opencv/ade/archive/v0.1.2e.zip
-- Try 1 failed
CMake Warning at cmake/OpenCVDownload.cmake:251 (message):
  ADE: Download failed: 6;"Could not resolve hostname"

  For details please refer to the download log file:

  /build/source/build/CMakeDownloadLog.txt

Call Stack (most recent call first):
  modules/gapi/cmake/DownloadADE.cmake:5 (ocv_download)
  modules/gapi/cmake/init.cmake:20 (include)
  cmake/OpenCVModule.cmake:298 (include)
  cmake/OpenCVModule.cmake:361 (_add_modules_1)
  cmake/OpenCVModule.cmake:408 (ocv_glob_modules)
  CMakeLists.txt:1068 (ocv_register_modules)


-- Checking for module 'gtk+-3.0'
```

which is caused by the empty hash here https://github.com/NixOS/nixpkgs/pull/374246/files#diff-bc7a9e5f8656c71e6a954a8c4f212407e65430c250db451832e06a1078879330R216

Will be fixed in #385821
