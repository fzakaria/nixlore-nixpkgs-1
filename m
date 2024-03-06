From: "adob" <adob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtspeech: unable to located text-to-speech plugins
Date: Wed, 06 Mar 2024 19:22:57 +0000
Message-ID: <293701.c1981614022@nixpkgs.nixlore.dev>
In-Reply-To: <293701@nixpkgs.nixlore.dev>
References: <293701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293701#issuecomment-1981614022
X-GitHub-Login: adob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to integrate wrapQtAppsHook into the workflow. I just want to run my binary under nix-shell and have it work. I did notice that things work when running under `nix-shell -p qt6.full`.

Here is my example application:

basic_example.pro
```
QT = texttospeech
SOURCES = hello.cc
```
hello.cc
```c++
#include <QTextToSpeech>
#include <stdio.h>
#include <unistd.h>

int main() {
    printf("hello world\n");
    QTextToSpeech tts;
    tts.say("hello world");

    sleep(5);
}
```
working example:
```
LOCALE_ARCHIVE=/usr/lib/locale/locale-archive nix-shell -p qt6.full
qmake
make
./basic_example
# it works
```
non-working example
```
LOCALE_ARCHIVE=/usr/lib/locale/locale-archive nix-shell -p qt6.full
./basic_example
# No text-to-speech plug-ins were found.
```
