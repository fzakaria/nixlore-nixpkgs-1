From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neural-amp-modeler-lv2: fix build with CMake 4.5
Date: Fri, 11 Dec 2026 13:24:48 +0000
Message-ID: <592477.c7621895598@nixpkgs.nixlore.dev>
In-Reply-To: <592477@nixpkgs.nixlore.dev>
References: <592477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592477#issuecomment-7621895598
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I don't get to see the hydra logs above for some reason but it seems this is broken in 26.11 as well:
```
-- Building Internal static A2 WaveNet models
-- NOT using multi-frame 8x8 convolution
-- WaveNet math is: FastMath
-- NOT building Internal static LSTM models
-- LSTM math is: FastMath
-- Default model quality scale factor is: 1.0
-- Default input dBu is: 12
-- WaveNet frame size is: 64
-- Convolution buffer padding size: 24
CMake Warning (deprecated) at deps/NeuralAudio/deps/RTNeural/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.

-- RTNeural -- Using Eigen backend (Default)
CMake Error at deps/NeuralAudio/NeuralAudio/CMakeLists.txt:190 (source_group):
  source_group given unknown argument:
  "/build/source/deps/NeuralAudio/NeuralAudio".

```
So maybe it might be worth backporting.
