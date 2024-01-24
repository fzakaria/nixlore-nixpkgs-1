From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox only does half of a pgo
Date: Wed, 24 Jan 2024 21:46:57 +0000
Message-ID: <283563.c1908968702@nixpkgs.nixlore.dev>
In-Reply-To: <283563@nixpkgs.nixlore.dev>
References: <283563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283563#issuecomment-1908968702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
firefox-unwrapped-aarch64-linux> profilingPhase completed in 11 minutes 58 seconds
firefox-unwrapped-aarch64-linux> Running phase: updateAutotoolsGnuConfigScriptsPhase
firefox-unwrapped-aarch64-linux> Running phase: configurePhase
firefox-unwrapped-aarch64-linux> ++++ '[' -e /build/merged.profdata ']'
firefox-unwrapped-aarch64-linux> ++++ echo 'Configuring with profiling data'
firefox-unwrapped-aarch64-linux> Configuring with profiling data
firefox-unwrapped-aarch64-linux> ++++ for i in "${!configureFlagsArray[@]}"
firefox-unwrapped-aarch64-linux> ++++ [[ --enable-profile-generate=cross = \-\-\e\n\a\b\l\e\-\p\r\o\f\i\l\e\-\g\e\n\e\r\a\t\e\=\c\r\o\s\s ]]
firefox-unwrapped-aarch64-linux> ++++ unset 'configureFlagsArray[i]'
firefox-unwrapped-aarch64-linux> ++++ for i in "${!configureFlagsArray[@]}"
firefox-unwrapped-aarch64-linux> ++++ [[ --with-google-location-service-api-keyfile=/build/google-api-key = \-\-\e\n\a\b\l\e\-\p\r\o\f\i\l\e\-\g\e\n\e\r\a\t\e\=\c\r\o\s\s ]]
firefox-unwrapped-aarch64-linux> ++++ for i in "${!configureFlagsArray[@]}"
firefox-unwrapped-aarch64-linux> ++++ [[ --with-google-safebrowsing-api-keyfile=/build/google-api-key = \-\-\e\n\a\b\l\e\-\p\r\o\f\i\l\e\-\g\e\n\e\r\a\t\e\=\c\r\o\s\s ]]
firefox-unwrapped-aarch64-linux> ++++ for i in "${!configureFlagsArray[@]}"
firefox-unwrapped-aarch64-linux> ++++ [[ --with-mozilla-api-keyfile=/build/mls-api-key = \-\-\e\n\a\b\l\e\-\p\r\o\f\i\l\e\-\g\e\n\e\r\a\t\e\=\c\r\o\s\s ]]
firefox-unwrapped-aarch64-linux> ++++ configureFlagsArray+=("--enable-profile-use=cross" "--with-pgo-profile-path="$TMPDIR/merged.profdata"" "--with-pgo-jarlog="$TMPDIR/jarlog"")
firefox-unwrapped-aarch64-linux> ++++ set +x
firefox-unwrapped-aarch64-linux> configure flags: --prefix=/nix/store/xlw6a3vswkmm31q0qww5z0gllvfrzfg7-firefox-unwrapped-122.0 --prefix=/nix/store/xlw6a3vswkmm31q0qww5z0gllvfrzfg7-firefox-unwrapped-122.0 --disable-tests --disable-updater --enable-application=browser --enable-default-toolkit=cairo-gtk3-wayland --enable-system-pixman --with-distribution-id=org.nixos --with-libclang-path=/nix/store/m8x1czl09as423jfbh6c0sqgn2hzmq6d-clang-17.0.6-lib/lib --with-system-ffi --with-system-icu --with-system-jpeg --with-system-libevent --with-system-libvpx --with-system-nspr --with-system-nss --with-system-png --with-system-webp --with-system-zlib --with-wasi-sysroot=/nix/store/0z8skcvzg5lvnba3d7w7j626yx1zg2vc-wasi-sysroot --host=aarch64-unknown-linux-gnu --target=aarch64-unknown-linux-gnu --enable-lto=cross --enable-linker=lld --enable-alsa --enable-crashreporter --enable-ffmpeg --enable-necko-wifi --enable-negotiateauth --enable-jack --enable-jemalloc --enable-pulseaudio --enable-sndio --enable-webrtc --disable-debug --enable-optimize --enable-release --enable-debug-symbols --disable-strip --disable-install-strip --enable-official-branding
```

So for some reason extending `configureFlagsArray` does not affect the resulting configure flags. Not yet sure why.
