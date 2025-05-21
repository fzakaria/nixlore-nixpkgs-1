From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: socket activation breaks speechd integration on several packages
Date: Wed, 21 May 2025 23:42:40 +0000
Message-ID: <409485.c2899512491@nixpkgs.nixlore.dev>
In-Reply-To: <409485@nixpkgs.nixlore.dev>
References: <409485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409485#issuecomment-2899512491
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm not exactly sure how these programs interact with the backend, I wrote up a quick C program that uses libspeechd similar to that snippet and it seems to work fine, as a temporary workaround I can probably get away with adding an autostart script that just runs `speech-dispatcher --timeout 0`.

i;e
```C
#include <speech-dispatcher/libspeechd.h>
#include <stdio.h>
int main() {

  SPDConnection *conn = spd_open("client", "conn", "user", SPD_MODE_THREADED);
  if (!conn) {
    printf("error!\n");
  }

  spd_say(conn, SPD_IMPORTANT, "hello there");
  return 0;
}
```
