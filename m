From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaka-packager: 2.6.1 -> 3.2.0
Date: Tue, 09 Apr 2024 12:35:41 +0000
Message-ID: <301846.c2045084126@nixpkgs.nixlore.dev>
In-Reply-To: <301846@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846#issuecomment-2045084126
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needing apple_sdk newer than current version for `x86_64-darwin`?

Testing x86_64-darwin right now and will report back :)

Edit: The build errors on x86_64-darwin appear to be unrelated to the SDK... Even with
```nix
  shaka-packager = darwin.apple_sdk_11_0.callPackage ../applications/video/shaka-packager {
    inherit (darwin.apple_sdk_11_0.frameworks) SystemConfiguration;
  };
```
I'm getting these abseil-cpp build errors -- but only on x86_64-darwin, everything builds fine on aarch64-darwin:
```cpp
       > /tmp/nix-build-shaka-packager-3.0.4.drv-0/source/packager/third_party/abseil-cpp/source/absl/flags/marshalling.h:284:13: note: candidate function not viable: no known conversion from 'const std::optional<double>' to 'absl::string_view' (aka 'basic_string_view<char>') for 1st argument
       > std::string AbslUnparseFlag(absl::string_view v);
       >             ^
       > /tmp/nix-build-shaka-packager-3.0.4.drv-0/source/packager/third_party/abseil-cpp/source/absl/flags/marshalling.h:285:13: note: candidate function not viable: no known conversion from 'const std::optional<double>' to 'const std::vector<std::string>' (aka 'const vector<basic_string<char>>') for 1st argument
       > std::string AbslUnparseFlag(const std::vector<std::string>&);
       >             ^
       > /tmp/nix-build-shaka-packager-3.0.4.drv-0/source/packager/third_party/abseil-cpp/source/absl/flags/marshalling.h:288:13: note: candidate template ignored: could not match 'absl::optional' against 'std::optional'
       > std::string AbslUnparseFlag(const absl::optional<T>& f) {
       >             ^
       > 2 errors generated.
```
Edit 2: It looks like abseil-cpp only enables C++17 compatibility on macOS 10.13 and newer "because the libc++ shared library shipped on the system doesn't have the requisite exported symbols". The shaka-packager Github workflow also explicitly states the macOS 10.13 or newer is required for compilation. I'm not sure why changing the apple_sdk did not already have this effect, but bumping the minimum macOS version in CMake works: `-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13`.
