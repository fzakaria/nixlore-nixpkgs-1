From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Thu, 15 May 2025 07:55:10 +0000
Message-ID: <343456.c2882911094@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2882911094
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch series also fixes the issue: [musescore/MuseScore#25016](https://github.com/musescore/MuseScore/pull/25016)
> 
> Overlay:
> 
> musescore = final: prev: prev.musescore.overrideAttrs (old: {
>   src = final.fetchFromGitHub {
>     owner = "musescore";
>     repo = "MuseScore";
>     rev = "e0ed76d4e5bce38df5cb30e27a7c9a6f65990125";
>     sha256 = "sha256-niCsWzN5cV49O+Mds0Mz13OyeEFZ+sfk0MbPeit0NUs=";
>   };
>   patches = [];
> });

At least on my end, building this doesn't go through …

```
…
[698/996] Building CXX object src/framework/cloud/CMakeFiles/muse_cloud.dir/Unity/unity_0_cxx.cxx.o
FAILED: src/framework/cloud/CMakeFiles/muse_cloud.dir/Unity/unity_0_cxx.cxx.o 
/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/g++ -DKORS_LOGGER_QT_SUPPORT -DKORS_PROFILER_ENABLED -DMUE_>
In file included from /build/source/build/src/framework/cloud/CMakeFiles/muse_cloud.dir/Unity/unity_0_cxx.cxx:16:
/build/source/src/framework/cloud/internal/abstractcloudservice.cpp: In member function 'void muse::cloud::AbstractCloudServic>
/build/source/src/framework/cloud/internal/abstractcloudservice.cpp:96:15: error: 'class QOAuth2AuthorizationCodeFlow' has no >
   96 |     m_oauth2->setTokenUrl(m_serverConfig.accessTokenUrl);
      |               ^~~~~~~~~~~
      |               setToken
/build/source/src/framework/cloud/internal/abstractcloudservice.cpp:108:54: error: 'serverReportedErrorOccurred' is not a memb>
  108 |     connect(m_oauth2, &QOAuth2AuthorizationCodeFlow::serverReportedErrorOccurred,
      |                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
[699/996] Generating qrc_appshell.cpp
…
```
