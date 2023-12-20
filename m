From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Wed, 20 Dec 2023 17:32:19 +0000
Message-ID: <272221.c1864870354@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1864870354
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, now that I read this again, this looks like it might be a libstdc++ compatibility issue:
```
[100%] Linking CXX executable sunshine
/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: /nix/store/2gjifw9iylbkiv56jyvfi2ybyc0ivibi-icu4c-73.2/lib/libicuuc.so.73: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'
```
The current workaround is: https://github.com/NixOS/nixpkgs/blob/e3f251c662bc525e4bae3edfa3fc67e52d690d4f/pkgs/development/libraries/opencv/4.x.nix#L90-L93
