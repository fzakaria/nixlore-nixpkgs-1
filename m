From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Tue, 30 Jan 2024 08:22:30 +0000
Message-ID: <284736.c1916301442@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1916301442
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant code to the error message is [here](https://github.com/qt/qtbase/blob/26993046283605a806f34ba604e7dcef20f34ba5/src/dbus/qdbus_symbols.cpp#L106), which tries to load `libdbus-1` by the function defined [here](https://github.com/qt/qtbase/blob/26993046283605a806f34ba604e7dcef20f34ba5/src/dbus/qdbus_symbols.cpp#L36). Therefore, the existence of the error means the failure to load the specific library, irrelevant to the status of the dbus service.

Mathematica should have a dependency on dbus similar to the following:

```
│   │   ├───/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib
│   │   │   ├───/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27 [...]
│   │   │   ├───/nix/store/qj7ran7zb6bjhclbnj4k8by422gj1y9f-systemd-minimal-255.2
```

Could you please use tools like `strace` to see which file the program tries to load and the result of the corresponding system call?
