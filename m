From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ente-auth: 4.3.5 -> 4.3.6
Date: Tue, 03 Jun 2025 09:13:32 +0000
Message-ID: <413174.c2934285365@nixpkgs.nixlore.dev>
In-Reply-To: <413174@nixpkgs.nixlore.dev>
References: <413174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413174#issuecomment-2934285365
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on x86_64-linux:

```
ente-auth> [  +81 ms] [1/9] Creating directories for 'sentry-native-populate'
ente-auth> [        ] [1/9] Performing download step (git clone) for 'sentry-native-populate'
ente-auth> [        ] Cloning into 'sentry-native-src'...
ente-auth> [        ] fatal: unable to access 'https://github.com/getsentry/sentry-native/': Could not resolve host: github.com
ente-auth> [        ] Cloning into 'sentry-native-src'...
ente-auth> [        ] fatal: unable to access 'https://github.com/getsentry/sentry-native/': Could not resolve host: github.com
ente-auth> [        ] Cloning into 'sentry-native-src'...
ente-auth> [        ] fatal: unable to access 'https://github.com/getsentry/sentry-native/': Could not resolve host: github.com
ente-auth> [        ] Had to git clone more than once: 3 times.
ente-auth> [        ] CMake Error at sentry-native-subbuild/sentry-native-populate-prefix/tmp/sentry-native-populate-gitclone.cmake:50 (message):
ente-auth> [        ]   Failed to clone repository: 'https://github.com/getsentry/sentry-native'
ente-auth> [        ] FAILED: sentry-native-populate-prefix/src/sentry-native-populate-stamp/sentry-native-populate-download /build/source/auth/build/linux/x64/release/_deps/sentry-native-subbuild/sentry-native-populate-prefix/src/sentry-native-populate-stamp/sentry-native-populate-download 
ente-auth> [        ] cd /build/source/auth/build/linux/x64/release/_deps && /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/auth/build/linux/x64/release/_deps/sentry-native-subbuild/sentry-native-populate-prefix/tmp/sentry-native-populate-gitclone.cmake && /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/bin/cmake -E touch /build/source/auth/build/linux/x64/release/_deps/sentry-native-subbuild/sentry-native-populate-prefix/src/sentry-native-populate-stamp/sentry-native-populate-download
ente-auth> [        ] ninja: build stopped: subcommand failed.
```
