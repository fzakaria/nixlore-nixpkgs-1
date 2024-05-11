From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/meson: explicitly use ambiant CMake during cross compilation
Date: Sat, 11 May 2024 12:02:44 +0000
Message-ID: <310453.c2105709022@nixpkgs.nixlore.dev>
In-Reply-To: <310453@nixpkgs.nixlore.dev>
References: <310453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310453#issuecomment-2105709022
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On this note, do you perhaps know if we should have _prefixed_ (in the sense of platforms) CMake?
>
> Yes, I think from the Meson perspective, the proper thing to do would be to have buildbuild cmake be called `cmake`, and buildhost cmake be called `<triple>-cmake`. But that would be a bit confusing to people expecting that if they put cmake in nativeBuildInputs, they'd get an executable called cmake. (This is confusing enough with pkg-config, and you don't usually run that by hand.) This would come up if there was a Meson package that used CMake for finding both build and host dependencies.

*nods*

> So I think it would be okay to go with this for now, and figure out how best to handle that when that case actually comes up.
>
> (Since I know you're part of upstream here: the best thing you can do is get all your dependencies using pkg-config! :P)

Tracked as part of https://git.lix.systems/lix-project/lix/issues/301 :).
