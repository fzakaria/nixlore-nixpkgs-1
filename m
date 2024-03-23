From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Sat, 23 Mar 2024 18:12:35 +0000
Message-ID: <289936.c2016565510@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2016565510
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build with flutter 3.19.0 the default flutter project.
I had to use the following flake: https://gist.github.com/FlafyDev/ef5e4f745f924f9980c931da588dbf9d (this is just what I used to make it work. there are probably other ways as well)

And also, since gradle has this line in `<proj>/android/settings.gradle`:
```
includeBuild("${settings.ext.flutterSdkPath}/packages/flutter_tools/gradle")
```
it tries to create a .gradle directory in Flutter's sdk, which on NixOS would be readonly.
To get around this I copied the contents of the directory to a new writable directory and changed the path.
This is ofc not an ideal solution and I'm currently looking to how(or if) I can change the .gradle path from Flutter's SDK. I don't know gradle very well...

EDIT 1:

just an idea without much knowledge about gradle, but maybe we can build that .gradle directory in the nix package so that it doesn't even need to create anything on when building the project at runtime?

EDIT 2:

edit 1 doesn't seem to be possible, it tries to write lock files in `.gradle` so making it readonly is not possible.. Unless it's possible to make  gradle not care about lock files.
