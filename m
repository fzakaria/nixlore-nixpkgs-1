From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Wed, 31 Jan 2024 08:08:44 +0000
Message-ID: <284736.c1918589430@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1918589430
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because `libdbus-1.so` is used as a target for searching through library paths instead of overwriting RPATH of binary files. This should not be the case if Qt is linked against DBus libraries, which is an option for building Qt.

I will install a patch later. For now, please use it in this inconvenient way.
