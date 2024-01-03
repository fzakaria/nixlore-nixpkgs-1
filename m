From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_invidious:_error_message_advises_to_set_`services.invidious?= =?utf-8?q?.database.user`_which_doesn=E2=80=99t_exist?=
Date: Wed, 03 Jan 2024 14:19:52 +0000
Message-ID: <278480.c1875445057@nixpkgs.nixlore.dev>
In-Reply-To: <278480@nixpkgs.nixlore.dev>
References: <278480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278480#issuecomment-1875445057
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct configuration should look like this if your state version is before 24.05:
```nix
services.invidious = {
  enable = true;
  settings.db.user = "invidious";
};
```
Looks like there is a mistake in the error message (`services.invidious.settings.db.user` and `services.invidious.database.user` are both specified and only the former is correct). Can you please try again with `services.invidious.settings.db.user` set to `"invidious"`?
