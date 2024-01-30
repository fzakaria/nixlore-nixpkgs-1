From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Tue, 30 Jan 2024 08:42:04 +0000
Message-ID: <284736.c1916333880@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1916333880
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On GNU/Linux, Qt uses `dlopen` and `dlsym`:
```
$ grep -r dlopen
qlibrary.cpp:        // and dlopen is known to crash while opening them
qlibrary.cpp:            // we need to dlopen() it before we can parse the metadata for further
qmachparser.cpp:                // have been dlopened(), so skip validity check if that's the case.
qlibrary_unix.cpp:    // emscripten does not support dlopen when using static linking
qlibrary_unix.cpp:    // library is reloaded with dlopen() at a later time.
qlibrary_unix.cpp:    // native library name first to avoid unnecessary calls to dlopen().
qlibrary_unix.cpp:            hnd = dlopen(QFile::encodeName(attempt), dlFlags);
qlibrary_unix.cpp:                hnd = dlopen(QFile::encodeName(attemptFromBundle.replace(u'/', u'_')), dlFlags);
qlibrary_unix.cpp:                // We only want to continue if dlopen failed due to that the shared library did not exist.
qlibrary_unix.cpp:            hnd = dlopen(QFile::encodeName(attempt), dlFlags);

$ grep -r dlsym
qlibrary_unix.cpp:                JniOnLoadPtr jniOnLoad = reinterpret_cast<JniOnLoadPtr>(dlsym(hnd, "JNI_OnLoad"));
qlibrary_unix.cpp:    return QFunctionPointer(dlsym(RTLD_DEFAULT, symbol));
qlibrary_unix.cpp:    return QFunctionPointer(dlsym(handle, symbol));
qlibrary_unix.cpp:    QFunctionPointer address = QFunctionPointer(dlsym(pHnd.loadAcquire(), symbol));
```
So, I think you need to look for calls to these two functions with regard to `libdbus-1`.
