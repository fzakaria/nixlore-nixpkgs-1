From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Thu, 08 Feb 2024 00:55:57 +0000
Message-ID: <284736.c1933190814@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1933190814
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `mathematica` contain a snippet similar to this one to set up paths for DBus?

```
LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+':'$LD_LIBRARY_PATH':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH/':''/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib'':'/':'}
LD_LIBRARY_PATH='/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib'$LD_LIBRARY_PATH
LD_LIBRARY_PATH=${LD_LIBRARY_PATH#':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH%':'}
export LD_LIBRARY_PATH
```
